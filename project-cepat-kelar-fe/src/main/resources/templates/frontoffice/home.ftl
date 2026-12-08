<#-- =======================================================
     HOME.FTL - VERSI TERPADU LANTAI 1 (MOBILE 9:20 & DESKTOP 16:9)
     ======================================================= -->
<#assign basePath = (basePath!"/images/frontoffice")>
<#assign mobileBg = "bg-home-mobile.webp">
<#assign desktopBg = "bg-home-desktop.webp">
<#assign totemImages = ["obj-totem-highlights.webp", "obj-totem-sorortan.webp"]>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/images/backoffice/Ellipse 2.png">
    <title>${pageTitle! "Beranda - Graha Pusat Literasi Magetan"}</title>
    
    <link rel="preload" href="${basePath}/${mobileBg}" as="image" media="(orientation: portrait)">
    <link rel="preload" href="${basePath}/${desktopBg}" as="image" media="(orientation: landscape)">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&family=Gelasio:ital,wght@0,400;0,700;1,400&family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* --- BASE & CANVAS ADAPTIF (1080x2400 Mobile / 1920x1080 Desktop) --- */
        body { background-color: #1a1a1a; margin: 0; height: 100vh; overflow: hidden; font-family: 'Lato', sans-serif; position: relative; }

        #homepage-canvas {
            width: 1080px; height: 2400px;
            background-color: #F7F3EE; position: absolute; top: 50%; left: 50%;
            transform: translate(-50%, -50%) scale(1); transform-origin: center center;
            box-shadow: 0 0 100px rgba(0,0,0,0.8); overflow: hidden; z-index: 1;
            will-change: transform;
        }

        .bg-illustration {
            position: absolute; inset: 0; width: 100% !important; height: 100% !important;
            max-width: none !important; object-fit: fill; z-index: 1; pointer-events: none; user-select: none;
        }

        /* --- LAYER VISUAL & KOTAK HOTSPOT TERPISAH --- */
        @keyframes mobileBeacon {
            0%, 100% { 
                filter: drop-shadow(0 0 3px rgba(255, 253, 249, 0.85))
                        drop-shadow(0 0 7px rgba(59, 89, 152, 0.25)); 
            } 
            50% { 
                filter: drop-shadow(0 0 5px rgba(255, 253, 249, 1))
                        drop-shadow(0 0 13px rgba(59, 89, 152, 0.55)); 
            }
        }

        .stage-layer {
            position: absolute;
            pointer-events: none;
            user-select: none;
            transition: transform 0.25s cubic-bezier(0.22, 1, 0.36, 1), filter 0.25s ease;
            animation: mobileBeacon 3.6s infinite ease-in-out;
        }

        .stage-layer img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            display: block;
        }

        .stage-layer.is-hovered {
            transform: translateY(-5px) scale(1.025);
            filter: drop-shadow(0 0 4px rgba(255, 255, 255, 1))
                    drop-shadow(0 0 16px rgba(59, 89, 152, 0.75));
            animation-play-state: paused;
        }

        .stage-layer.is-active-press {
            transform: scale(0.96);
            filter: drop-shadow(0 0 4px rgba(255, 255, 255, 1))
                    drop-shadow(0 0 15px rgba(59, 89, 152, 0.9));
            animation-play-state: paused;
        }

        /* Area Klik Presisi */
        .hotspot-hitarea { 
            position: absolute; z-index: 25; cursor: pointer; border: none; background: transparent; outline: none;
            -webkit-tap-highlight-color: transparent;
            user-select: none;
        }

        /* Kapsul Label Petunjuk (Khusus Hover Desktop) */
        .hotspot-label {
            position: absolute;
            top: -18px;
            left: 50%;
            transform: translate(-50%, 8px) scale(0.95);
            background-color: #3B5998;
            color: #F7F3EE;
            border: 2px solid #F7F3EE;
            padding: 8px 22px;
            border-radius: 9999px;
            font-family: 'Lato', sans-serif;
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 0.5px;
            white-space: nowrap;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
            opacity: 0;
            pointer-events: none;
            z-index: 35;
            transition: opacity 0.25s ease, transform 0.25s cubic-bezier(0.22, 1, 0.36, 1);
        }

        @media (hover: hover) and (pointer: fine) {
            .hotspot-hitarea:hover .hotspot-label {
                opacity: 1;
                transform: translate(-50%, 0) scale(1);
            }
        }

        /* --- SISTEM OVERLAY --- */
        .overlay-mask { 
            position: absolute; inset: 0; 
            background: rgba(0,0,0,0.85); 
            display: none; justify-content: center; align-items: center; 
            z-index: 9999; backdrop-filter: blur(8px); 
        }
        .overlay-container { 
            width: 864px; height: 1536px; 
            background: #F7F3EE; border-radius: 40px; 
            position: relative; overflow: hidden; display: none; 
            flex-direction: column; border: 4px solid #3B5998;
            box-shadow: 0 0 50px rgba(0,0,0,0.5);
            transform-origin: center center;
        }
        #homepage-canvas.is-desktop .overlay-container {
            transform: scale(0.66);
        }

        .close-overlay { 
            position: absolute; top: 30px; right: 30px; 
            width: 60px; height: 60px; 
            background: #3B5998; color: white; border-radius: 50%; 
            display: flex; align-items: center; justify-content: center; 
            cursor: pointer; z-index: 1000; font-size: 30px; font-weight: bold; 
            transition: background 0.2s;
        }
        .close-overlay:hover { background: #ef4444; }
        
        .content-scroll, .aesthetic-scroll {
            padding: 0; 
            overflow-y: auto;
            flex-grow: 1;
            scrollbar-width: none; 
        }
        
        .overlay-container *::-webkit-scrollbar { width: 8px; background-color: transparent; }
        .overlay-container *::-webkit-scrollbar-track { background-color: transparent; border-radius: 10px; }
        .overlay-container *::-webkit-scrollbar-thumb {
            background-color: rgba(71, 85, 105, 0.3); border-radius: 10px;
            border: 2px solid transparent; background-clip: padding-box;
        }
        .overlay-container *::-webkit-scrollbar-thumb:hover { background-color: rgba(71, 85, 105, 0.6); }
    </style>
</head>
<body>

    <div id="homepage-canvas">
        <img id="bg-illustration" src="${basePath}/${mobileBg}" alt="Interior Library" class="bg-illustration" fetchpriority="high">

        <div id="stage-layers"></div>
        <div id="stage-hotspots"></div>

        <div id="overlay-mask" class="overlay-mask" onclick="closeAllOverlays()">
            <div id="section-highlights" class="overlay-container" onclick="event.stopPropagation()">
                <div class="close-overlay" onclick="closeAllOverlays()">&times;</div>
                <div class="content-scroll">
                    <#attempt><#include "highlights.ftl"><#recover><p class="p-10">Gagal memuat sorotan.</p></#attempt>
                </div>
            </div>

            <div id="section-programs" class="overlay-container" onclick="event.stopPropagation()">
                <div class="close-overlay" onclick="closeAllOverlays()">&times;</div>
                <div class="content-scroll">
                    <#attempt><#include "activities.ftl"><#recover><p class="p-10">Gagal memuat program.</p></#attempt>
                </div>
            </div>

            <div id="section-events" class="overlay-container !bg-[#f7f0cb] !p-0 !border-0" onclick="event.stopPropagation()">
                <div onclick="closeAllOverlays()" class="absolute top-8 right-10 text-[28px] font-bold cursor-pointer text-black z-[1000] hover:text-red-500">X</div>
                <div class="h-full w-full overflow-y-auto aesthetic-scroll">
                    <#attempt><#include "events.ftl"><#recover><p class="p-10">Gagal memuat agenda.</p></#attempt>
                </div>
            </div>

            <div id="section-profile" class="overlay-container !bg-[#f7f0cb] !p-0 !border-0" onclick="event.stopPropagation()">
                <div onclick="closeAllOverlays()" class="absolute top-10 right-12 text-[60px] font-light cursor-pointer text-[#334155] hover:text-red-500 transition-colors z-[1000]">&times;</div>
                <div class="h-full w-full overflow-y-auto aesthetic-scroll">
                    <#attempt><#include "profile.ftl"><#recover><p class="p-10">Gagal memuat profil.</p></#attempt>
                </div>
            </div>

            <div id="section-articles" class="overlay-container !bg-[#f7f0cb] !p-0 !border-0" onclick="event.stopPropagation()">
                <div onclick="closeAllOverlays()" id="gplArticleCloseBtn" class="absolute top-8 right-10 text-[60px] font-bold cursor-pointer text-[#1e293b] hover:text-red-600 transition-all z-[1000] leading-none">&times;</div>
                <div class="h-full w-full overflow-y-auto aesthetic-scroll" id="article-scroll-area">
                    <#attempt><#include "articles.ftl"><#recover><p class="p-10 text-center font-bold text-red-500 mt-20">Gagal memuat artikel.</p></#attempt>
                </div>
            </div>
        </div> 
    </div>

    <script>
        const BASE_PATH = "${basePath}";
        const LANTAI2_URL = "${lantaiUrl! '/home-alt'}";
        const TOTEM_IMAGES = [
            <#list totemImages as img>"${basePath}/${img}"<#if img?has_next>,</#if></#list>
        ];

        const HOME_STAGE_CONFIG = {
            mobile: {
                width: 1080,
                height: 2400,
                bg: "${mobileBg}",
                items: [
                    {
                        id: "lift",
                        label: "Ke Lantai 2",
                        zIndex: 4,
                        delay: "1.8s",
                        src: "obj-lift-home.webp",
                        layer: { left: 49.2, top: 61.2, width: 29.5, height: 27.0 },
                        hotspot: { left: 54.0, top: 65.0, width: 19.5, height: 19.5 },
                        action: () => { location.href = LANTAI2_URL; }
                    },
                    {
                        id: "kalender",
                        label: "Agenda",
                        zIndex: 5,
                        delay: "1.2s",
                        src: "obj-kalender.webp",
                        layer: { left: 26.8, top: 60.8, width: 32.5, height: 23.0 },
                        hotspot: { left: 30.5, top: 63.8, width: 25.0, height: 15.0 },
                        action: () => openOverlay('section-events')
                    },
                    {
                        id: "lukisan",
                        label: "Profil",
                        zIndex: 5,
                        delay: "2.4s",
                        src: "obj-lukisan.webp",
                        flipX: true,
                        layer: { left: 72.5, top: 59.8, width: 28.0, height: 19.0 },
                        hotspot: { left: 75.5, top: 62.5, width: 22.0, height: 13.5 },
                        action: () => openOverlay('section-profile')
                    },
                    {
                        id: "mejalayanan",
                        label: "Layanan & Program",
                        zIndex: 7,
                        delay: "0.6s",
                        src: "obj-meja-layanan.webp",
                        layer: { left: 23.5, top: 70.2, width: 42.0, height: 24.5 },
                        hotspot: { left: 27.5, top: 74.0, width: 34.0, height: 15.5 },
                        action: () => openOverlay('section-programs')
                    },
                    {
                        id: "troli",
                        label: "Berita & Artikel",
                        zIndex: 8,
                        delay: "3.0s",
                        src: "obj-troli.webp",
                        layer: { left: 71.5, top: 70.5, width: 30.0, height: 20.5 },
                        hotspot: { left: 74.0, top: 73.5, width: 24.5, height: 14.0 },
                        action: () => openArticleOverlay()
                    },
                    {
                        id: "totem",
                        label: "Sorotan",
                        zIndex: 10,
                        delay: "0s",
                        isTotem: true,
                        frameSrc: "obj-totem-frame.webp",
                        layer: { left: 3.2, top: 70.8, width: 26.5, height: 31.5 },
                        hotspot: { left: 5.2, top: 73.5, width: 22.0, height: 25.5 },
                        action: () => openOverlay('section-highlights')
                    }
                ]
            },
            desktop: {
                width: 1920,
                height: 1080,
                bg: "${desktopBg}",
                items: [
                    {
                        id: "lift",
                        label: "Ke Lantai 2",
                        zIndex: 4,
                        delay: "1.8s",
                        src: "obj-lift-home.webp",
                        layer: { left: 49.8, top: 59.5, width: 17.5, height: 29.0 },
                        hotspot: { left: 53.5, top: 65.0, width: 9.5, height: 21.0 },
                        action: () => { location.href = LANTAI2_URL; }
                    },
                    {
                        id: "kalender",
                        label: "Agenda",
                        zIndex: 5,
                        delay: "1.2s",
                        src: "obj-kalender.webp",
                        layer: { left: 41.5, top: 52.5, width: 17.0, height: 31.5 },
                        hotspot: { left: 44.0, top: 61.5, width: 12.0, height: 13.5 },
                        action: () => openOverlay('section-events')
                    },
                    {
                        id: "lukisan",
                        label: "Profil",
                        zIndex: 5,
                        delay: "2.4s",
                        src: "obj-lukisan.webp",
                        flipX: true,
                        layer: { left: 55.0, top: 55.0, width: 23.0, height: 29.5 },
                        hotspot: { left: 58.0, top: 61.5, width: 17.0, height: 16.5 },
                        action: () => openOverlay('section-profile')
                    },
                    {
                        id: "mejalayanan",
                        label: "Layanan & Program",
                        zIndex: 7,
                        delay: "0.6s",
                        src: "obj-meja-layanan.webp",
                        layer: { left: 38.5, top: 61.5, width: 24.0, height: 34.5 },
                        hotspot: { left: 42.5, top: 73.5, width: 16.0, height: 14.5 },
                        action: () => openOverlay('section-programs')
                    },
                    {
                        id: "troli",
                        label: "Berita & Artikel",
                        zIndex: 8,
                        delay: "3.0s",
                        src: "obj-troli.webp",
                        layer: { left: 54.0, top: 67.5, width: 24.5, height: 32.5 },
                        hotspot: { left: 57.5, top: 75.5, width: 17.5, height: 17.5 },
                        action: () => openArticleOverlay()
                    },
                    {
                        id: "totem",
                        label: "Sorotan",
                        zIndex: 10,
                        delay: "0s",
                        isTotem: true,
                        frameSrc: "obj-totem-frame.webp",
                        layer: { left: 30.0, top: 58.5, width: 16.5, height: 42.5 },
                        hotspot: { left: 33.5, top: 64.5, width: 9.5, height: 32.5 },
                        action: () => openOverlay('section-highlights')
                    }
                ]
            }
        };

        let currentStageMode = null;
        let totemInterval = null;

        function isDesktopViewport() {
            return window.innerWidth >= 768 && window.innerWidth > window.innerHeight;
        }

        function renderStage(force = false) {
            const modeKey = isDesktopViewport() ? 'desktop' : 'mobile';
            if (!force && currentStageMode === modeKey) return;
            currentStageMode = modeKey;

            const cfg = HOME_STAGE_CONFIG[modeKey];
            const canvas = document.getElementById('homepage-canvas');
            const bgImg = document.getElementById('bg-illustration');
            const layersWrap = document.getElementById('stage-layers');
            const hotspotsWrap = document.getElementById('stage-hotspots');

            canvas.style.width = cfg.width + 'px';
            canvas.style.height = cfg.height + 'px';
            canvas.classList.toggle('is-desktop', modeKey === 'desktop');
            bgImg.src = BASE_PATH + '/' + cfg.bg;

            layersWrap.innerHTML = '';
            hotspotsWrap.innerHTML = '';

            cfg.items.forEach(item => {
                const layerEl = document.createElement('div');
                layerEl.className = 'stage-layer';
                layerEl.style.left = item.layer.left + '%';
                layerEl.style.top = item.layer.top + '%';
                layerEl.style.width = item.layer.width + '%';
                layerEl.style.height = item.layer.height + '%';
                layerEl.style.zIndex = item.zIndex;
                layerEl.style.animationDelay = item.delay;

                if (item.isTotem) {
                    const screenImg = document.createElement('img');
                    screenImg.id = 'totem-screen';
                    screenImg.src = TOTEM_IMAGES[0] || '';
                    screenImg.className = 'absolute inset-0 w-full h-full transition-opacity duration-500';
                    screenImg.style.objectFit = 'contain';
                    screenImg.style.zIndex = '5';
                    screenImg.alt = '';
                    screenImg.onerror = () => { screenImg.src = TOTEM_IMAGES[0] || ''; };
                    layerEl.appendChild(screenImg);

                    const frameImg = document.createElement('img');
                    frameImg.src = BASE_PATH + '/' + item.frameSrc;
                    frameImg.className = 'relative w-full h-full';
                    frameImg.style.objectFit = 'contain';
                    frameImg.style.zIndex = '10';
                    frameImg.alt = '';
                    layerEl.appendChild(frameImg);
                } else {
                    const img = document.createElement('img');
                    img.src = BASE_PATH + '/' + item.src;
                    img.alt = item.label;
                    if (item.flipX) {
                        img.style.transform = 'scaleX(-1)';
                    }
                    layerEl.appendChild(img);
                }

                layersWrap.appendChild(layerEl);

                const btn = document.createElement('button');
                btn.type = 'button';
                btn.className = 'hotspot-hitarea';
                btn.style.left = item.hotspot.left + '%';
                btn.style.top = item.hotspot.top + '%';
                btn.style.width = item.hotspot.width + '%';
                btn.style.height = item.hotspot.height + '%';
                btn.setAttribute('aria-label', item.label);

                const labelSpan = document.createElement('span');
                labelSpan.className = 'hotspot-label';
                labelSpan.textContent = item.label;
                btn.appendChild(labelSpan);

                btn.addEventListener('mouseenter', () => layerEl.classList.add('is-hovered'));
                btn.addEventListener('mouseleave', () => {
                    layerEl.classList.remove('is-hovered');
                    layerEl.classList.remove('is-active-press');
                });
                btn.addEventListener('mousedown', () => layerEl.classList.add('is-active-press'));
                btn.addEventListener('mouseup', () => layerEl.classList.remove('is-active-press'));
                btn.addEventListener('click', item.action);

                hotspotsWrap.appendChild(btn);
            });

            startTotemSlideshow();
        }

        function startTotemSlideshow() {
            if (totemInterval) clearInterval(totemInterval);
            const totemScreen = document.getElementById('totem-screen');
            if (!totemScreen || TOTEM_IMAGES.length <= 1) return;

            const validImages = [];
            let loadedCount = 0;

            TOTEM_IMAGES.forEach((src, idx) => {
                const probe = new Image();
                probe.onload = () => {
                    validImages[idx] = src;
                    loadedCount++;
                    if (loadedCount === TOTEM_IMAGES.length) runLoop(validImages.filter(Boolean));
                };
                probe.onerror = () => {
                    console.warn("Gambar totem tidak ditemukan (404):", src);
                    loadedCount++;
                    if (loadedCount === TOTEM_IMAGES.length) runLoop(validImages.filter(Boolean));
                };
                probe.src = src;
            });

            function runLoop(list) {
                if (list.length <= 1) return;
                let currentIndex = 0;
                totemInterval = setInterval(() => {
                    totemScreen.style.opacity = '0';
                    setTimeout(() => {
                        currentIndex = (currentIndex + 1) % list.length;
                        totemScreen.src = list[currentIndex];
                        totemScreen.style.opacity = '1';
                    }, 400);
                }, 4000);
            }
        }

        // ==========================================
        // 1. MANAJEMEN OVERLAY & NAVIGASI ARTIKEL
        // ==========================================
        function openOverlay(id) { 
            const containers = document.querySelectorAll('.overlay-container'); 
            containers.forEach(c => c.style.display = 'none');

            const mask = document.getElementById('overlay-mask');
            const target = document.getElementById(id);
            if (mask) mask.style.display = 'flex'; 
            if (target) target.style.display = 'flex'; 
        }

        function normalizeProgramText(str) {
            return String(str || '')
                .toLowerCase()
                .replace(/ditempat/g, 'di tempat')
                .replace(/ruang baca anak/g, 'anak')
                .replace(/[^a-z0-9\s]/g, ' ')
                .replace(/\s+/g, ' ')
                .trim();
        }

        function findMatchingArticle(queryText) {
            if (typeof artDbArticles === 'undefined' || !Array.isArray(artDbArticles)) return null;
            const raw = String(queryText || '').trim();
            if (!raw) return null;

            const byId = artDbArticles.find(a => String(a.id) === raw && String(a.id) !== '0');
            if (byId) return byId;

            const normQuery = normalizeProgramText(raw);
            if (!normQuery) return null;

            let match = artDbArticles.find(a => String(a.id) !== '0' && normalizeProgramText(a.title) === normQuery);
            if (match) return match;

            match = artDbArticles.find(a => {
                if (String(a.id) === '0') return false;
                const normTitle = normalizeProgramText(a.title);
                return normTitle.includes(normQuery) || normQuery.includes(normTitle);
            });
            if (match) return match;

            const stopWords = ['layanan', 'kegiatan', 'program', 'di', 'dan', 'untuk', 'yang', 'ke'];
            const keywords = normQuery.split(' ').filter(w => w.length > 2 && !stopWords.includes(w));
            if (keywords.length > 0) {
                match = artDbArticles.find(a => {
                    if (String(a.id) === '0') return false;
                    const normTitle = normalizeProgramText(a.title);
                    return keywords.every(kw => normTitle.includes(kw));
                });
                if (match) return match;
            }

            return null;
        }

        function openArticleOverlay(articleIdOrTitle) {
            openOverlay('section-articles');

            if (typeof artOpenDetail === 'function' && articleIdOrTitle !== undefined && articleIdOrTitle !== null && String(articleIdOrTitle).trim() !== '') {
                const found = findMatchingArticle(articleIdOrTitle);
                if (found) {
                    artOpenDetail(found.id);
                    return;
                }
                artOpenDetail(articleIdOrTitle);
            } else if (typeof artNavigateTo === 'function') {
                artNavigateTo('home');
            }
        }

        function extractProgramCardTitle(linkEl) {
            let parent = linkEl.parentElement;
            for (let i = 0; i < 4 && parent && parent.id !== 'section-programs'; i++) {
                const heading = parent.querySelector('h1, h2, h3, h4, h5, h6, strong, b, [class*="font-bold"], [class*="font-semibold"]');
                if (heading && heading !== linkEl && !heading.contains(linkEl)) {
                    const txt = heading.innerText.trim();
                    if (txt && txt.toLowerCase() !== 'baca ceritanya di sini.' && txt.toLowerCase() !== 'jelajahi selengkapnya.') {
                        return txt;
                    }
                }
                parent = parent.parentElement;
            }
            return '';
        }
        
        function closeAllOverlays() { 
            const mask = document.getElementById('overlay-mask');
            if (mask) mask.style.display = 'none'; 

            const containers = document.querySelectorAll('.overlay-container'); 
            containers.forEach(c => c.style.display = 'none'); 

            if (typeof artNavigateTo === 'function') {
                artNavigateTo('home');
            }

            if (window.location.search.includes('openId=')) {
                window.history.replaceState({}, document.title, window.location.pathname);
            }
        }

        // ==========================================
        // 2. SKALA KANVAS OTOMATIS (MOBILE & DESKTOP)
        // ==========================================
        function scaleCanvas() {
            renderStage(false);
            const canvas = document.getElementById('homepage-canvas');
            if (!canvas) return;
            const cfg = HOME_STAGE_CONFIG[currentStageMode || 'mobile'];
            const scale = Math.min(window.innerWidth / cfg.width, window.innerHeight / cfg.height);
            canvas.style.transform = "translate(-50%, -50%) scale(" + scale + ")";
        }

        window.addEventListener('resize', scaleCanvas);
        window.addEventListener('DOMContentLoaded', () => {
            renderStage(true);
            scaleCanvas();
        });
        setTimeout(scaleCanvas, 100);

        // ==========================================
        // 3. AUTO-OPEN ARTIKEL & INTERSEPTOR LINK
        // ==========================================
        document.addEventListener("DOMContentLoaded", function() {
            const urlParams = new URLSearchParams(window.location.search);
            const openArticleId = urlParams.get('openId');
            if (openArticleId) {
                openArticleOverlay(openArticleId);
            }

            const canvas = document.getElementById('homepage-canvas');
            if (canvas) {
                canvas.addEventListener('click', function(e) {
                    const link = e.target.closest('a');
                    if (!link) return;

                    const href = (link.getAttribute('href') || '').trim();

                    if (href.includes('openId=')) {
                        e.preventDefault();
                        const match = href.match(/openId=([^&]+)/);
                        if (match && match[1]) {
                            const targetId = decodeURIComponent(match[1]);
                            const foundById = findMatchingArticle(targetId);
                            if (foundById) {
                                openArticleOverlay(foundById.id);
                            } else {
                                const cardTitle = extractProgramCardTitle(link);
                                openArticleOverlay(cardTitle || targetId);
                            }
                        }
                        return;
                    }

                    if (link.closest('#section-programs') && (href === '#' || href === '' || href.endsWith('/home#'))) {
                        e.preventDefault();
                        const cardTitle = extractProgramCardTitle(link);
                        openArticleOverlay(cardTitle);
                    }
                }, true);
            }
        });
    </script>
</body>
</html>