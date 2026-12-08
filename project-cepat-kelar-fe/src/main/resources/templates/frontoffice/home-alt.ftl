<#-- =======================================================
     HOME-ALT.FTL - VERSI TERPADU FINAL (MOBILE & DESKTOP)
     ======================================================= -->
<#assign basePath = (basePath!"/images/frontoffice")>
<#assign pageTitle = "Lantai 2 - Graha Pusat Literasi Magetan">
<#assign mobileBg = "bg-alt-mobile.webp">
<#assign desktopBg = "bg-alt-desktop.webp">

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <link rel="icon" type="image/png" href="/images/backoffice/Ellipse 2.png">
    <title>${pageTitle}</title>
    
    <link rel="preload" href="${basePath}/${mobileBg}" as="image" media="(orientation: portrait)">
    <link rel="preload" href="${basePath}/${desktopBg}" as="image" media="(orientation: landscape)">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&family=Gelasio:ital,wght@0,400;0,700;1,400&family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        html, body {
            background-color: #1a1a1a;
            margin: 0;
            padding: 0;
            width: 100%;
            height: 100%;
            overflow: hidden !important;
            overflow-x: clip !important;
            overflow-y: clip !important;
            overscroll-behavior: none;
            font-family: 'Lato', sans-serif;
            -webkit-font-smoothing: antialiased;
        }

        #viewport-lock {
            position: relative;
            width: 100%;
            height: 100%;
            overflow: hidden !important;
            overflow-x: clip !important;
            overflow-y: clip !important;
            touch-action: none;
        }

        img {
            image-rendering: -webkit-optimize-contrast;
            transform: translateZ(0);
            backface-visibility: hidden;
        }

        #homepage-canvas {
            width: 1080px;
            height: 1920px;
            background-color: #F7F3EE;
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(1);
            transform-origin: center center;
            box-shadow: 0 0 100px rgba(0,0,0,0.8);
            overflow: hidden !important;
            touch-action: none;
            z-index: 1;
            will-change: transform;
        }

        .bg-illustration {
            position: absolute;
            inset: 0;
            width: 100% !important;
            height: 100% !important;
            max-width: none !important;
            object-fit: fill;
            z-index: 1;
            pointer-events: none;
            user-select: none;
        }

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

        @keyframes scannerMove {
            0% { top: 18%; opacity: 0; }
            15%, 85% { opacity: 0.9; }
            100% { top: 82%; opacity: 0; }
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
            transform: translateY(-4px) scale(1.02);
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

        .scanner-line {
            position: absolute;
            left: 34%;
            width: 32%;
            height: 3px;
            background: linear-gradient(90deg, transparent, rgba(255, 253, 249, 0.95), transparent); 
            box-shadow: 0 0 12px rgba(59, 89, 152, 0.75);
            z-index: 15;
            animation: scannerMove 3.4s infinite ease-in-out;
            pointer-events: none;
        }

        .hotspot-hitarea { 
            position: absolute;
            z-index: 25;
            cursor: pointer;
            border: none;
            background: transparent;
            outline: none;
            -webkit-tap-highlight-color: transparent;
            user-select: none;
        }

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

        .hotspot-label-lower {
            top: 28px;
        }

        @media (hover: hover) and (pointer: fine) {
            .hotspot-hitarea:hover .hotspot-label {
                opacity: 1;
                transform: translate(-50%, 0) scale(1);
            }
        }

        .overlay-mask { 
            position: absolute;
            inset: 0; 
            background: rgba(0,0,0,0.85); 
            display: none;
            justify-content: center;
            align-items: center; 
            z-index: 9999;
            backdrop-filter: blur(8px); 
        }

        .overlay-container { 
            width: 864px;
            height: 1536px; 
            background: #FAF6ED;
            border-radius: 40px; 
            position: relative;
            overflow: hidden;
            display: none; 
            flex-direction: column; 
            box-shadow: 0 0 50px rgba(0,0,0,0.5);
            transform-origin: center center;
        }

        #homepage-canvas.is-desktop .overlay-container {
            transform: scale(0.66);
        }

        .content-scroll { 
            padding: 0; 
            overflow-y: auto;
            flex-grow: 1; 
            touch-action: pan-y;
            scrollbar-width: none;
            scroll-behavior: smooth;
        }
        .content-scroll::-webkit-scrollbar { display: none; }
    </style>
</head>
<body>

    <div id="viewport-lock">
        <div id="homepage-canvas">
            <img id="bg-illustration" src="${basePath}/${mobileBg}" alt="Interior Lantai 2" class="bg-illustration" fetchpriority="high">

            <div id="stage-layers"></div>
            <div id="stage-hotspots"></div>

            <div id="overlay-mask" class="overlay-mask" onclick="closeAllOverlays()">
                <div id="section-collections" class="overlay-container" onclick="event.stopPropagation()">
                    <div class="absolute top-8 right-10 text-[60px] font-bold cursor-pointer text-[#1e293b] hover:text-red-600 transition-all z-[1000] leading-none" onclick="closeAllOverlays()">&times;</div>
                    <div class="content-scroll">
                        <#attempt>
                            <#include "collections.ftl">
                        <#recover>
                            <div class="p-20 text-center flex flex-col items-center justify-center h-full">
                                <i class="fas fa-book-open text-6xl text-slate-300 mb-6"></i>
                                <h2 class="text-4xl font-bold text-[#3B5998] mb-4">Katalog Koleksi</h2>
                                <p class="text-xl text-slate-600">File <code class="bg-slate-200 px-2 rounded">collections.ftl</code> belum ditemukan di folder template atau gagal dimuat.</p>
                            </div>
                        </#attempt>
                    </div>
                </div>

                <div id="section-audio" class="overlay-container" onclick="event.stopPropagation()">
                    <div class="absolute top-8 right-10 text-[60px] font-bold cursor-pointer text-[#1e293b] hover:text-red-600 transition-all z-[1000] leading-none" onclick="closeAllOverlays()">&times;</div>
                    <div class="content-scroll">
                        <#attempt>
                            <#include "audio.ftl">
                        <#recover>
                            <div class="p-20 text-center flex flex-col items-center justify-center h-full">
                                <i class="fas fa-headphones text-6xl text-slate-300 mb-6"></i>
                                <h2 class="text-4xl font-bold text-[#3B5998] mb-4">Audio &amp; Podcast</h2>
                                <p class="text-xl text-slate-600">File <code class="bg-slate-200 px-2 rounded">audio.ftl</code> belum ditemukan di folder template atau gagal dimuat.</p>
                            </div>
                        </#attempt>
                    </div>
                </div>

                <div id="section-facilities" class="overlay-container" onclick="event.stopPropagation()">
                    <div class="absolute top-8 right-10 text-[60px] font-bold cursor-pointer text-[#1e293b] hover:text-red-600 transition-all z-[1000] leading-none" onclick="closeAllOverlays()">&times;</div>
                    <div class="content-scroll">
                        <#attempt>
                            <#include "facilities.ftl">
                        <#recover>
                            <div class="p-20 text-center flex flex-col items-center justify-center h-full">
                                <i class="fas fa-couch text-6xl text-slate-300 mb-6"></i>
                                <h2 class="text-4xl font-bold text-[#3B5998] mb-4">Fasilitas Ruang Baca</h2>
                                <p class="text-xl text-slate-600">File <code class="bg-slate-200 px-2 rounded">facilities.ftl</code> belum ditemukan di folder template atau gagal dimuat.</p>
                            </div>
                        </#attempt>
                    </div>
                </div>

                <div id="section-voting" class="overlay-container" onclick="event.stopPropagation()">
                    <div class="absolute top-8 right-10 text-[60px] font-bold cursor-pointer text-[#1e293b] hover:text-red-600 transition-all z-[1000] leading-none" onclick="closeAllOverlays()">&times;</div>
                    <div class="content-scroll">
                        <#attempt>
                            <#include "voting.ftl">
                        <#recover>
                            <div class="p-20 text-center flex flex-col items-center justify-center h-full">
                                <i class="fas fa-box-archive text-6xl text-slate-300 mb-6"></i>
                                <h2 class="text-4xl font-bold text-[#3B5998] mb-4">Ruang Aspirasi</h2>
                                <p class="text-xl text-slate-600">File <code class="bg-slate-200 px-2 rounded">voting.ftl</code> belum ditemukan di folder template atau gagal dimuat.</p>
                            </div>
                        </#attempt>
                    </div>
                </div>
            </div> 
        </div>
    </div>

    <script>
        const BASE_PATH = "${basePath}";
        const BERANDA_URL = "${berandaUrl! '/home'}";

        const ALT_STAGE_CONFIG = {
            mobile: {
                width: 1080,
                height: 1920,
                bg: "${mobileBg}",
                items: [
                    {
                        id: "rak-atas",
                        label: "Katalog Koleksi",
                        zIndex: 5,
                        delay: "0s",
                        src: "obj-rak-atas.webp",
                        layer: { left: 14.5, top: 27.5, width: 70.0, height: 22.0 },
                        hotspot: { left: 19.5, top: 29.5, width: 63.0, height: 18.0 },
                        action: () => openOverlay('section-collections')
                    },
                    {
                        id: "lift",
                        label: "Ke Lantai 1",
                        zIndex: 6,
                        delay: "0.7s",
                        src: "obj-lift-alt.webp",
                        layer: { left: 1.5, top: 46.5, width: 43.5, height: 22.0 },
                        hotspot: { left: 16.5, top: 48.0, width: 14.0, height: 18.5 },
                        action: () => { location.href = BERANDA_URL; }
                    },
                    {
                        id: "pod",
                        label: "Audio & Podcast",
                        zIndex: 6,
                        delay: "1.4s",
                        src: "obj-pod.webp",
                        hasScanner: true,
                        layer: { left: 26.3, top: 47.2, width: 52.0, height: 18.0 },
                        hotspot: { left: 42.5, top: 48.5, width: 19.5, height: 15.5 },
                        action: () => openOverlay('section-audio')
                    },
                    {
                        id: "meja-terakota",
                        label: "Fasilitas Ruang Baca",
                        labelLower: true,
                        zIndex: 12,
                        delay: "2.1s",
                        src: "obj-meja-terakota.webp",
                        layer: { left: 15.5, top: 57.5, width: 60.5, height: 19.0 },
                        hotspot: { left: 26.5, top: 59.5, width: 39.0, height: 15.5 },
                        action: () => openOverlay('section-facilities')
                    },
                    {
                        id: "kotak-suara",
                        label: "Kotak Aspirasi",
                        zIndex: 15,
                        delay: "2.8s",
                        src: "obj-kotak-suara.webp",
                        layer: { left: 0.0, top: 66.0, width: 39.0, height: 17.5 },
                        hotspot: { left: 11.5, top: 67.5, width: 17.0, height: 14.5 },
                        action: () => openOverlay('section-voting')
                    }
                ]
            },
            desktop: {
                width: 1920,
                height: 1080,
                bg: "${desktopBg}",
                items: [
                    {
                        id: "rak-atas",
                        label: "Katalog Koleksi",
                        zIndex: 5,
                        delay: "0s",
                        src: "obj-rak-atas.webp",
                        layer: { left: 6.7, top: 0.5, width: 98.0, height: 47 },
                        hotspot: { left: 36.8, top: 8.5, width: 39.5, height: 27.5 },
                        action: () => openOverlay('section-collections')
                    },
                    {
                        id: "lift",
                        label: "Ke Lantai 1",
                        zIndex: 6,
                        delay: "0.7s",
                        src: "obj-lift-alt.webp",
                        layer: { left: 23.5, top: 37.3, width: 32.0, height: 42.5 },
                        hotspot: { left: 35.5, top: 43.0, width: 9.8, height: 36.5 },
                        action: () => { location.href = BERANDA_URL; }
                    },
                    {
                        id: "pod",
                        label: "Audio & Podcast",
                        zIndex: 6,
                        delay: "1.4s",
                        src: "obj-pod.webp",
                        hasScanner: true,
                        layer: { left: 42.2, top: 39.5, width: 32.0, height: 37.5 },
                        hotspot: { left: 51.2, top: 44.5, width: 11.2, height: 33.0 },
                        action: () => openOverlay('section-audio')
                    },
                    {
                        id: "meja-terakota",
                        label: "Fasilitas Ruang Baca",
                        labelLower: true,
                        zIndex: 12,
                        delay: "2.1s",
                        src: "obj-meja-terakota.webp",
                        layer: { left: 29.0, top: 58.0, width: 56.0, height: 32.5 },
                        hotspot: { left: 41.5, top: 66.0, width: 25.0, height: 24.5 },
                        action: () => openOverlay('section-facilities')
                    },
                    {
                        id: "kotak-suara",
                        label: "Kotak Aspirasi",
                        zIndex: 15,
                        delay: "2.8s",
                        src: "obj-kotak-suara.webp",
                        layer: { left: 25.0, top: 71.5, width: 23.0, height: 24.5 },
                        hotspot: { left: 33.0, top: 73.5, width: 9.5, height: 21.0 },
                        action: () => openOverlay('section-voting')
                    }
                ]
            }
        };

        let currentAltMode = null;

        function isDesktopViewport() {
            return window.innerWidth >= 768 && window.innerWidth > window.innerHeight;
        }

        function renderAltStage(force = false) {
            const modeKey = isDesktopViewport() ? 'desktop' : 'mobile';
            if (!force && currentAltMode === modeKey) return;
            currentAltMode = modeKey;

            const cfg = ALT_STAGE_CONFIG[modeKey];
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

                const img = document.createElement('img');
                img.src = BASE_PATH + '/' + item.src;
                img.alt = item.label;
                layerEl.appendChild(img);

                if (item.hasScanner) {
                    const scannerWrap = document.createElement('div');
                    scannerWrap.className = 'absolute inset-0 overflow-hidden pointer-events-none';
                    scannerWrap.style.zIndex = '15';
                    const line = document.createElement('div');
                    line.className = 'scanner-line';
                    scannerWrap.appendChild(line);
                    layerEl.appendChild(scannerWrap);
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
                labelSpan.className = 'hotspot-label' + (item.labelLower ? ' hotspot-label-lower' : '');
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
        }

        function openOverlay(id) { 
            const containers = document.querySelectorAll('.overlay-container'); 
            containers.forEach(c => c.style.display = 'none');

            const mask = document.getElementById('overlay-mask');
            const target = document.getElementById(id);
            if (mask) mask.style.display = 'flex';
            if (target) {
                target.style.display = 'flex';
                const scrollBox = target.querySelector('.content-scroll');
                if (scrollBox) scrollBox.scrollTop = 0;
            }
        }
        
        function closeAllOverlays() { 
            const mask = document.getElementById('overlay-mask');
            if (mask) mask.style.display = 'none';

            const containers = document.querySelectorAll('.overlay-container'); 
            containers.forEach(c => c.style.display = 'none'); 

            if (typeof window.stopAudioFragment === "function") {
                window.stopAudioFragment();
            } else if (typeof stopAudio === "function") {
                stopAudio();
            }
        }

        function resetWindowScroll() {
            window.scrollTo(0, 0);
            document.documentElement.scrollTop = 0;
            document.documentElement.scrollLeft = 0;
            document.body.scrollTop = 0;
            document.body.scrollLeft = 0;
        }

        function scaleCanvas() {
            resetWindowScroll();
            renderAltStage(false);
            const canvas = document.getElementById('homepage-canvas');
            if (!canvas) return;
            const cfg = ALT_STAGE_CONFIG[currentAltMode || 'mobile'];
            const scale = Math.min(window.innerWidth / cfg.width, window.innerHeight / cfg.height);
            canvas.style.transform = "translate(-50%, -50%) scale(" + scale + ")";
        }

        window.addEventListener('scroll', resetWindowScroll, { passive: true });
        document.addEventListener('wheel', (e) => {
            if (!e.target.closest('.content-scroll')) {
                e.preventDefault();
            }
        }, { passive: false });
        document.addEventListener('touchmove', (e) => {
            if (!e.target.closest('.content-scroll')) {
                e.preventDefault();
            }
        }, { passive: false });
        window.addEventListener('keydown', (e) => {
            const scrollKeys = ['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight', 'Space', ' ', 'PageUp', 'PageDown', 'Home', 'End'];
            if (scrollKeys.includes(e.key) && !e.target.closest('.content-scroll')) {
                e.preventDefault();
            }
        }, { passive: false });

        renderAltStage(true);
        scaleCanvas();
        window.addEventListener('DOMContentLoaded', () => {
            renderAltStage(true);
            scaleCanvas();
        });
        window.addEventListener('load', () => {
            renderAltStage(true);
            scaleCanvas();
        });
        window.addEventListener('resize', scaleCanvas);
        setTimeout(scaleCanvas, 100); 
    </script>
</body>
</html>