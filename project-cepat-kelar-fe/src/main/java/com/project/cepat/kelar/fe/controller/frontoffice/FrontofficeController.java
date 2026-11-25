package com.project.cepat.kelar.fe.controller.frontoffice;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import com.project.cepat.kelar.common.constant.ArticleStatus;
import com.project.cepat.kelar.jpa.model.Article;
import com.project.cepat.kelar.jpa.model.Comment;
import com.project.cepat.kelar.jpa.model.Event;
import com.project.cepat.kelar.jpa.model.Highlight;
import com.project.cepat.kelar.jpa.model.Voting;
import com.project.cepat.kelar.service.backoffice.ArticleService;
import com.project.cepat.kelar.service.backoffice.AudioService;
import com.project.cepat.kelar.service.backoffice.CollectionService;
import com.project.cepat.kelar.service.backoffice.CommentService;
import com.project.cepat.kelar.service.backoffice.EventService;
import com.project.cepat.kelar.service.backoffice.HighlightService;
import com.project.cepat.kelar.service.backoffice.VotingService;

@Controller
public class FrontofficeController {

    private static final SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("dd MMM yyyy");

    @Autowired(required = false)
    private HighlightService highlightService;

    @Autowired(required = false)
    private CollectionService collectionService;

    @Autowired(required = false)
    private AudioService audioService;

    @Autowired(required = false)
    private VotingService votingService;

    @Autowired(required = false)
    private ArticleService articleService;

    @Autowired(required = false)
    private CommentService commentService;

    @Autowired(required = false)
    private EventService eventService;

    // --- LANDING & NAVIGATION ---
    @GetMapping({"/", "/landing-page"})
    public String landingPage() {
        return "frontoffice/landing-page";
    }

    @GetMapping("/loading")
    public String loadingAlias() {
        return "frontoffice/loading-page";
    }

    @GetMapping("/home")
    public String home(@RequestParam(required = false) Long openId, ModelMap model) {
        loadHomeData(model, openId);
        return "frontoffice/home";
    }

    @GetMapping("/home-alt")
    public String homeAlt(@RequestParam(required = false) Long openId, ModelMap model) {
        loadHomeData(model, openId);
        return "frontoffice/home-alt";
    }

    @SuppressWarnings("rawtypes")
    private void loadHomeData(ModelMap model, Long openId) {
        try {
            // 1. DATA KOLEKSI BUKU
            if (collectionService != null) {
                var bookPage = collectionService.getPageableActive(PageRequest.of(0, 150));
                model.addAttribute("bookList", bookPage.getContent());
                model.addAttribute("collections", bookPage);
            }

            // 2. DATA AUDIO
            if (audioService != null) {
                var audioPage = audioService.getPageableActive(PageRequest.of(0, 50));
                model.addAttribute("audios", audioPage.getContent());
                model.addAttribute("audioList", audioPage.getContent());
            }

            // 3. DATA VOTING
            if (votingService != null) {
                Voting activeVoting = votingService.getActiveVoting();
                if (activeVoting != null) {
                    model.addAttribute("voting", activeVoting);
                    model.addAttribute("participants", votingService.getEntriesByVotingId(activeVoting.getId()));
                }
            }

            // 4. DATA ARTIKEL & KOMENTAR (Muat semua artikel terpublikasi)
            List<Article> rawArticles = new ArrayList<>();
            if (articleService != null) {
                try {
                    rawArticles = articleService.getAll();
                } catch (Exception e) {
                    try {
                        rawArticles = articleService.getByStatus(ArticleStatus.PUBLISHED);
                    } catch (Exception ignored) {}
                }
            }

            if (rawArticles == null) {
                rawArticles = new ArrayList<>();
            }

            List<Article> publishedArticles = rawArticles.stream()
                .filter(a -> a.getStatus() == null || a.getStatus() == ArticleStatus.PUBLISHED)
                .sorted(Comparator.comparing(Article::getId, Comparator.nullsLast(Comparator.naturalOrder())).reversed())
                .collect(Collectors.toList());

            List articleListMaps = new ArrayList<>();
            for (Article a : publishedArticles) {
                Map<String, Object> aMap = new HashMap<>();
                aMap.put("id", a.getId());
                aMap.put("title", a.getTitle() != null ? a.getTitle() : "");
                aMap.put("content", a.getContent() != null ? a.getContent() : "");
                aMap.put("img", "/admin/articles/image/" + a.getId());

                List commentMaps = new ArrayList<>();
                if (commentService != null) {
                    try {
                        Pageable pageable = PageRequest.of(0, 100);
                        Page<Comment> commentPage = commentService.getCommentsByArticleId(a.getId(), pageable);
                        for (Comment c : commentPage.getContent()) {
                            if ("Tampil".equalsIgnoreCase(c.getStatus()) || "Published".equalsIgnoreCase(c.getStatus())) {
                                Map<String, Object> cMap = new HashMap<>();
                                cMap.put("sender", c.getSender() != null ? c.getSender() : "Anonim");
                                cMap.put("content", c.getContent() != null ? c.getContent() : "");
                                cMap.put("date", c.getCommentDate() != null ? DATE_FORMAT.format(c.getCommentDate()) : "");
                                commentMaps.add(cMap);
                            }
                        }
                    } catch (Exception e) {
                        System.out.println("Error loading comments for article " + a.getId() + ": " + e.getMessage());
                    }
                }
                aMap.put("comments", commentMaps);
                articleListMaps.add(aMap);
            }

            model.addAttribute("openId", openId);
            model.addAttribute("articlesMap", articleListMaps);
            model.addAttribute("articles", publishedArticles);

            // 5. DATA HIGHLIGHT / SOROTAN
            if (highlightService != null) {
                List faqs = new ArrayList<>();
                for (Highlight item : highlightService.getPublishedList()) {
                    Map<String, Object> faq = new HashMap<>();
                    faq.put("question", item.getQuestion());
                    faq.put("answer", item.getAnswer());
                    faqs.add(faq);
                }
                model.addAttribute("faqs", faqs);
            } else {
                model.addAttribute("faqs", new ArrayList<>());
            }

            // 6. DATA AGENDA / EVENT
            Map<String, Object> primaryEvent = new HashMap<>();
            List upcomingEventList = new ArrayList<>();

            if (eventService != null) {
                try {
                    var rawEvents = eventService.getPageableActive(PageRequest.of(0, 20)).getContent();

                    List<Event> events = new ArrayList<>();
                    for (Event ev : rawEvents) {
                        if (ev.getStatus() != null && "PUBLISHED".equalsIgnoreCase(ev.getStatus().trim())) {
                            events.add(ev);
                        }
                    }

                    SimpleDateFormat indonesianFormatter = new SimpleDateFormat("dd MMMM yyyy", new Locale("id", "ID"));

                    if (!events.isEmpty()) {
                        Event primary = events.get(0);
                        primaryEvent.put("id", primary.getId());
                        primaryEvent.put("title", primary.getName() != null ? primary.getName() : "Agenda Literasi");
                        primaryEvent.put("description", primary.getEventDescription() != null ? primary.getEventDescription() : "-");
                        primaryEvent.put("dateLabel", primary.getEventDate() != null ? indonesianFormatter.format(primary.getEventDate()) : "Tanggal belum tersedia");
                        if (primary.getPosterImageData() != null && primary.getPosterImageData().length > 0) {
                            primaryEvent.put("imageUrl", "/admin/events/image/" + primary.getId());
                        }
                    }

                    String[] iconClasses = {"fa-book-open", "fa-calendar-days", "fa-users", "fa-lightbulb", "fa-graduation-cap", "fa-chalkboard-user"};

                    int limitCount = Math.min(events.size(), 3);
                    for (int index = 1; index < limitCount; index++) {
                        Event event = events.get(index);
                        Map<String, Object> next = new HashMap<>();
                        next.put("id", event.getId());
                        next.put("title", event.getName() != null ? event.getName() : "Agenda");
                        next.put("dateLabel", event.getEventDate() != null ? indonesianFormatter.format(event.getEventDate()) : "Tanggal belum tersedia");
                        next.put("iconClass", iconClasses[(index - 1) % iconClasses.length]);
                        upcomingEventList.add(next);
                    }
                } catch (Exception e) {
                    System.out.println("Error mapping frontoffice events: " + e.getMessage());
                }
            }

            if (primaryEvent.isEmpty()) {
                primaryEvent.put("title", "Jadwal Kegiatan Literasi");
                primaryEvent.put("description", "Belum ada agenda yang dipublikasikan.");
                primaryEvent.put("dateLabel", "Tanggal belum tersedia");
            }

            model.addAttribute("primaryEvent", primaryEvent);
            model.addAttribute("upcomingEventList", upcomingEventList);

        } catch (Exception e) {
            System.out.println("ERROR memuat data beranda frontoffice: " + e.getMessage());
        }
    }

    @GetMapping("/highlights")
    public String highlights(ModelMap model) {
        try {
            if (highlightService != null) {
                List faqs = new ArrayList<>();
                for (var item : highlightService.getPublishedList()) {
                    Map<String, Object> faq = new HashMap<>();
                    faq.put("question", item.getQuestion());
                    faq.put("answer", item.getAnswer());
                    faqs.add(faq);
                }
                model.addAttribute("faqs", faqs);
            }
        } catch (Exception ignored) {
            model.addAttribute("faqs", new ArrayList<>());
        }
        return "frontoffice/highlights";
    }

    @GetMapping("/activities") public String activities() { return "frontoffice/activities"; }
    @GetMapping("/facilities") public String facilities() { return "frontoffice/facilities"; }
    @GetMapping("/programs") public String programs() { return "frontoffice/programs"; }
    @GetMapping("/profile") public String profile() { return "frontoffice/profile"; }
    @GetMapping("/loading-page") public String loadingPage() { return "frontoffice/loading-page"; }
    @GetMapping("/search") public String search() { return "frontoffice/search-results-collections"; }
    @GetMapping("/filter") public String filter() { return "frontoffice/filter"; }
    @GetMapping("/articles-details/{id}") public String articleDetail(@PathVariable("id") String id) { return "frontoffice/article-detail"; }
}