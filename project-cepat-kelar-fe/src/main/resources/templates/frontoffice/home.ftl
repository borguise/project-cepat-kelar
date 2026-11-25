<#-- =======================================================
     HOME.FTL - VERSI FINAL TERPADU LANTAI 1
     ======================================================= -->
<#-- Variabel Konfigurasi -->
<#assign basePath = (basePath!"/images/frontoffice")>
<#assign totemImages = ["sorotan12.png", "sorotan22.png"]>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="/images/backoffice/Ellipse 2.png">
    <title>${pageTitle! "Beranda - Graha Pusat Literasi Magetan"}</title>
    
    <link rel="preload" href="${basePath}/bg.png" as="image" fetchpriority="high">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&family=Gelasio:ital,wght@0,400;0,700;1,400&family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* --- BASE & CANVAS (1080x1920 Kaku) --- */
        body { background-color: #1a1a1a; margin: 0; height: 100vh; overflow: hidden; font-family: 'Lato', sans-serif; position: relative; }

        #homepage-canvas {
            width: 1080px !important; height: 1920px !important;
            background-color: #F7F3EE; position: absolute; top: 50%; left: 50%;
            transform: translate(-50%, -50%) scale(1); transform-origin: center center;
            box-shadow: 0 0 100px rgba(0,0,0,0.8); overflow: hidden; z-index: 1;
            will-change: transform;
        }

        .bg-illustration { position: absolute; inset: 0; width: 1080px !important; height: 1920px !important; max-width: none !important; object-fit: fill; z-index: 1; }

        /* --- HOTSPOT ADAPTIF: MOBILE-FIRST + DESKTOP HOVER & TOOLTIP --- */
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

        .hotspot { 
            position: absolute; z-index: 10; cursor: pointer; border: none; background: none; outline: none;
            -webkit-tap-highlight-color: transparent;
            user-select: none;
            transition: transform 0.25s cubic-bezier(0.22, 1, 0.36, 1), filter 0.25s ease; 
            animation: mobileBeacon 3.6s infinite ease-in-out; 
        }

        /* Jeda bergantian agar pendar mengalir tenang dan tidak berkedip serempak */
        .hotspot:nth-of-type(2) { animation-delay: 0.6s; }
        .hotspot:nth-of-type(3) { animation-delay: 1.2s; }
        .hotspot:nth-of-type(4) { animation-delay: 1.8s; }
        .hotspot:nth-of-type(5) { animation-delay: 2.4s; }
        .hotspot:nth-of-type(6) { animation-delay: 3.0s; }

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
            z-index: 30;
            transition: opacity 0.25s ease, transform 0.25s cubic-bezier(0.22, 1, 0.36, 1);
        }

        /* Efek Jelajah Kursor (Aktif di Laptop / Komputer) */
        @media (hover: hover) and (pointer: fine) {
            .hotspot:hover { 
                transform: translateY(-5px) scale(1.03); 
                filter: drop-shadow(0 0 4px rgba(255, 255, 255, 1))
                        drop-shadow(0 0 16px rgba(59, 89, 152, 0.75)); 
                animation-play-state: paused;
                z-index: 20;
            }
            .hotspot:hover .hotspot-label {
                opacity: 1;
                transform: translate(-50%, 0) scale(1);
            }
        }

        /* Efek Tekan / Ketuk (Berlaku di HP maupun Komputer) */
        .hotspot:active { 
            transform: scale(0.95); 
            filter: drop-shadow(0 0 4px rgba(255, 255, 255, 1))
                    drop-shadow(0 0 15px rgba(59, 89, 152, 0.9)); 
            animation-play-state: paused;
        }

        /* --- SISTEM OVERLAY (Ukuran 864x1536 sesuai Kiosk) --- */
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
        
        /* --- KUSTOMISASI SCROLL BAR ESTETIK --- */
        .content-scroll, .aesthetic-scroll {
            padding: 0; 
            overflow-y: auto;
            flex-grow: 1;
            scrollbar-width: none; 
        }
        
        .overlay-container *::-webkit-scrollbar {
            width: 8px; 
            background-color: transparent; 
        }

        .overlay-container *::-webkit-scrollbar-track {
            background-color: transparent; 
            border-radius: 10px;
        }

        .overlay-container *::-webkit-scrollbar-thumb {
            background-color: rgba(71, 85, 105, 0.3); 
            border-radius: 10px;
            border: 2px solid transparent; 
            background-clip: padding-box;
            transition: background-color 0.3s ease;
        }

        .overlay-container *::-webkit-scrollbar-thumb:hover {
            background-color: rgba(71, 85, 105, 0.6); 
        }
    </style>
</head>
<body>

    <div id="homepage-canvas">
        <img src="${basePath}/bg.png" alt="Interior Library" class="bg-illustration" fetchpriority="high">

        <#-- 1. TOTEM HIGHLIGHT -->
        <button class="hotspot w-[198px] h-[531px] left-[30px] top-[1300px]" onclick="openOverlay('section-highlights')">
            <span class="hotspot-label">Sorotan</span>
            <div class="absolute bg-[#4A4A4A] z-[4] skew-y-[-26deg] rounded-[2px] flex items-center justify-center" 
                 style="top: 10%; left: 10%; width: 90%; height: 80%;">
                <span class="text-[#F7F3EE] font-black text-[22px] text-center uppercase tracking-[1px] leading-tight block transform -translate-y-3 translate-x-1">
                    #salam<br>literasi
                </span>
            </div>
            
            <#-- Layar Totem -->
            <img id="totem-screen" 
                 src="${basePath}/${totemImages[0]}" 
                 data-images="<#list totemImages as img>${basePath}/${img}<#if img?has_next>,</#if></#list>"
                 class="absolute object-cover transition-opacity duration-500" 
                 style="top: 3%; left: 10%; width: 90%; height: 86%; z-index: 5; filter: contrast(0.95) brightness(1.05);" alt="Content">
                 
            <img src="${basePath}/sorotankosong2.png" class="absolute inset-0 z-10 pointer-events-none" alt="Frame">
        </button>

        <#-- 2. MEJA -->
        <button class="hotspot w-96 h-60 left-[305px] top-[1468px]" onclick="openOverlay('section-programs')">
            <span class="hotspot-label">Layanan &amp; Program</span>
            <img src="${basePath}/meja.png" alt="Meja">
        </button>

        <#-- 3. KALENDER -->
        <button class="hotspot w-72 h-64 left-[305px] top-[1203px]" onclick="openOverlay('section-events')">
            <span class="hotspot-label">Agenda</span>
            <img src="${basePath}/kalender.png" alt="Kalender">
        </button>
        
        <#-- 4. LIFT -->
        <button class="hotspot w-48 h-72 left-[635px] top-[1320px]" onclick="location.href='${lantaiUrl! '/home-alt'}'">
            <span class="hotspot-label">Ke Lantai 2</span>
            <img src="${basePath}/lift.png" alt="Lift">
        </button>

        <#-- 5. FIGURA -->
        <button class="hotspot w-48 h-40 left-[861px] top-[1281px]" onclick="openOverlay('section-profile')">
            <span class="hotspot-label">Profil</span>
            <img src="${basePath}/figura.png" alt="Figura">
        </button>

        <#-- 6. TROLI -->
        <button class="hotspot w-80 h-80 left-[825px] top-[1427px]" onclick="openArticleOverlay()">
            <span class="hotspot-label">Berita &amp; Artikel</span>
            <img src="${basePath}/troli.png" alt="Troli">
        </button>

        <#-- =======================================================
             SISTEM MODAL / OVERLAY KIOSK (864x1536)
             ======================================================= -->
        <div id="overlay-mask" class="overlay-mask" onclick="closeAllOverlays()">
            
            <#-- Overlay Sorotan -->
            <div id="section-highlights" class="overlay-container" onclick="event.stopPropagation()">
                <div class="close-overlay" onclick="closeAllOverlays()">&times;</div>
                <div class="content-scroll">
                    <#attempt><#include "highlights.ftl"><#recover><p class="p-10">Gagal memuat sorotan.</p></#attempt>
                </div>
            </div>

            <#-- Overlay Program -->
            <div id="section-programs" class="overlay-container" onclick="event.stopPropagation()">
                <div class="close-overlay" onclick="closeAllOverlays()">&times;</div>
                <div class="content-scroll">
                    <#attempt><#include "activities.ftl"><#recover><p class="p-10">Gagal memuat program.</p></#attempt>
                </div>
            </div>

            <#-- Overlay Agenda -->
            <div id="section-events" class="overlay-container !bg-[#f7f0cb] !p-0 !border-0" onclick="event.stopPropagation()">
                <div onclick="closeAllOverlays()" class="absolute top-8 right-10 text-[28px] font-bold cursor-pointer text-black z-[1000] hover:text-red-500">X</div>
                <div class="h-full w-full overflow-y-auto aesthetic-scroll">
                    <#attempt><#include "events.ftl"><#recover><p class="p-10">Gagal memuat agenda.</p></#attempt>
                </div>
            </div>

            <#-- Overlay Profil (Figura) -->
            <div id="section-profile" class="overlay-container !bg-[#f7f0cb] !p-0 !border-0" onclick="event.stopPropagation()">
                <div onclick="closeAllOverlays()" class="absolute top-10 right-12 text-[60px] font-light cursor-pointer text-[#334155] hover:text-red-500 transition-colors z-[1000]">&times;</div>
                <div class="h-full w-full overflow-y-auto aesthetic-scroll">
                    <#attempt><#include "profile.ftl"><#recover><p class="p-10">Gagal memuat profil.</p></#attempt>
                </div>
            </div>

            <#-- Overlay Artikel (Troli) -->
            <div id="section-articles" class="overlay-container !bg-[#f7f0cb] !p-0 !border-0" onclick="event.stopPropagation()">
                <div onclick="closeAllOverlays()" id="gplArticleCloseBtn" class="absolute top-8 right-10 text-[60px] font-bold cursor-pointer text-[#1e293b] hover:text-red-600 transition-all z-[1000] leading-none">&times;</div>
                <div class="h-full w-full overflow-y-auto aesthetic-scroll" id="article-scroll-area">
                    <#attempt><#include "articles.ftl"><#recover><p class="p-10 text-center font-bold text-red-500 mt-20">Gagal memuat artikel.</p></#attempt>
                </div>
            </div>

        </div> 
    </div>

    <script>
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

            // Cek berdasarkan ID langsung
            const byId = artDbArticles.find(a => String(a.id) === raw && String(a.id) !== '0');
            if (byId) return byId;

            const normQuery = normalizeProgramText(raw);
            if (!normQuery) return null;

            // 1. Cocok persis setelah normalisasi
            let match = artDbArticles.find(a => String(a.id) !== '0' && normalizeProgramText(a.title) === normQuery);
            if (match) return match;

            // 2. Cocok sebagian (substring)
            match = artDbArticles.find(a => {
                if (String(a.id) === '0') return false;
                const normTitle = normalizeProgramText(a.title);
                return normTitle.includes(normQuery) || normQuery.includes(normTitle);
            });
            if (match) return match;

            // 3. Cocok berdasarkan kata kunci utama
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
        // 2. SKALA KANVAS OTOMATIS
        // ==========================================
        function scaleCanvas() {
            const canvas = document.getElementById('homepage-canvas');
            if (!canvas) return;
            const scale = Math.min(window.innerWidth / 1080, window.innerHeight / 1920);
            canvas.style.transform = "translate(-50%, -50%) scale(" + scale + ")";
        }

        window.addEventListener('resize', scaleCanvas);
        window.addEventListener('DOMContentLoaded', scaleCanvas);
        setTimeout(scaleCanvas, 100);

        // ==========================================
        // 3. AUTO-OPEN ARTIKEL, INTERSEPTOR LINK & TOTEM
        // ==========================================
        document.addEventListener("DOMContentLoaded", function() {
            // Buka overlay artikel otomatis jika URL mengandung ?openId=...
            const urlParams = new URLSearchParams(window.location.search);
            const openArticleId = urlParams.get('openId');
            if (openArticleId) {
                openArticleOverlay(openArticleId);
            }

            // Tangkap klik tautan di dalam Layanan/Kegiatan (#section-programs) maupun tautan ?openId=...
            // Parameter 'true' (capture phase) memastikan klik tertangkap sebelum dihentikan oleh stopPropagation() modal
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

            // Animasi Slideshow Totem
            const totemScreen = document.getElementById('totem-screen');
            
            if (totemScreen) {
                const imageString = totemScreen.getAttribute('data-images');
                const images = imageString ? imageString.split(',') : [];
                
                let currentIndex = 0;

                if (images.length > 1) {
                    setInterval(() => {
                        totemScreen.style.opacity = '0'; 
                        
                        setTimeout(() => {
                            currentIndex = (currentIndex + 1) % images.length;
                            totemScreen.src = images[currentIndex];
                            
                            totemScreen.onload = () => {
                                totemScreen.style.opacity = '1';
                            };
                        }, 500); 
                    }, 4000); 
                }
            }
        });
    </script>
</body>
</html>