package com.project.cepat.kelar.fe.controller;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.nio.charset.StandardCharsets;
import java.time.LocalDate;

@RestController
public class SeoController {

    private static final String BASE_URL = "https://grahaliterasimagetan.my.id";

    @GetMapping(value = "/robots.txt", produces = MediaType.TEXT_PLAIN_VALUE)
    public ResponseEntity<String> robotsTxt() {
        String content = "User-agent: *\n"
                + "Allow: /\n"
                + "Disallow: /backoffice/\n"
                + "Disallow: /admin/\n"
                + "Sitemap: " + BASE_URL + "/sitemap.xml\n";

        return ResponseEntity.ok()
                .contentType(new MediaType("text", "plain", StandardCharsets.UTF_8))
                .body(content);
    }

    @GetMapping(value = "/sitemap.xml", produces = MediaType.APPLICATION_XML_VALUE)
    public ResponseEntity<String> sitemapXml() {
        String today = LocalDate.now().toString();

        String xml = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
                + "<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n"
                + urlBlock("/", today, "daily", "1.0")
                + urlBlock("/home", today, "weekly", "0.9")
                + urlBlock("/home-alt", today, "weekly", "0.8")
                + "</urlset>\n";

        return ResponseEntity.ok()
                .contentType(new MediaType("application", "xml", StandardCharsets.UTF_8))
                .body(xml);
    }

    private String urlBlock(String path, String lastmod, String changefreq, String priority) {
        return "  <url>\n"
                + "    <loc>" + BASE_URL + path + "</loc>\n"
                + "    <lastmod>" + lastmod + "</lastmod>\n"
                + "    <changefreq>" + changefreq + "</changefreq>\n"
                + "    <priority>" + priority + "</priority>\n"
                + "  </url>\n";
    }
}