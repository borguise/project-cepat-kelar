<#-- =======================================================
     HOME-ALT.FTL - KIOSK MAIN INTERFACE (LANTAI 2)
     Fitur: Hotspot Adaptif Mobile-First, Presisi Layer 3D, Smart Overlay
     ======================================================= -->

<#-- Konfigurasi Path & URL -->
<#assign basePath = (basePath!"/images/frontoffice")>
<#assign pageTitle = "Lantai 2 - Graha Pusat Literasi Magetan">

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <link rel="icon" type="image/png" href="/images/backoffice/Ellipse 2.png">
    <title>${pageTitle}</title>
    
    <link rel="preload" href="${basePath}/Latar2.png" as="image" fetchpriority="high">
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&family=Gelasio:ital,wght@0,400;0,700;1,400&family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* --- OPTIMASI VISUAL & KETAJAMAN --- */
        body { 
            background-color: #1a1a1a; margin: 0; height: 100vh; width: 100vw; overflow: hidden; 
            font-family: 'Lato', sans-serif; position: relative; 
            -webkit-font-smoothing: antialiased;
        }

        img {
            image-rendering: -webkit-optimize-contrast;
            image-rendering: crisp-edges;
            transform: translateZ(0); 
            backface-visibility: hidden;
        }

        /* --- KANVAS UTAMA (KUNCI 1080x1920) --- */
        #homepage-canvas {
            width: 1080px !important; height: 1920px !important;
            background-color: #F7F3EE; 
            position: absolute; top: 50%; left: 50%;
            transform: translate(-50%, -50%) scale(1); transform-origin: center center;
            box-shadow: 0 0 100px rgba(0,0,0,0.8); overflow: hidden;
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

        @keyframes scannerMove {
            0% { top: 12%; opacity: 0; }
            15%, 85% { opacity: 0.9; }
            100% { top: 84%; opacity: 0; }
        }

        .hotspot { 
            position: absolute; cursor: pointer; border: none; background: none; padding: 0; outline: none; 
            -webkit-tap-highlight-color: transparent;
            user-select: none;
            transition: transform 0.25s cubic-bezier(0.22, 1, 0.36, 1), filter 0.25s ease; 
            animation: mobileBeacon 3.6s infinite ease-in-out;
        }

        /* Jeda bergantian agar pendar mengalir tenang dan tidak berkedip serempak */
        .hotspot:nth-of-type(2) { animation-delay: 0.7s; }
        .hotspot:nth-of-type(3) { animation-delay: 1.4s; }
        .hotspot:nth-of-type(4) { animation-delay: 2.1s; }
        .hotspot:nth-of-type(5) { animation-delay: 2.8s; }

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
            z-index: 40;
            transition: opacity 0.25s ease, transform 0.25s cubic-bezier(0.22, 1, 0.36, 1);
        }

        /* Penyesuaian posisi label untuk objek di tepi kanan kanvas */
        .hotspot-label-right {
            left: auto;
            right: 12px;
            transform: translate(0, 8px) scale(0.95);
        }

        /* Penyesuaian posisi label agar tidak menutupi furnitur di belakangnya */
        .hotspot-label-lower {
            top: 28px;
        }

        /* Efek Jelajah Kursor (Hanya aktif di Laptop / Komputer) */
        @media (hover: hover) and (pointer: fine) {
            .hotspot:hover { 
                transform: translateY(-3px) scale(1.015); 
                filter: drop-shadow(0 0 4px rgba(255, 255, 255, 1))
                        drop-shadow(0 0 15px rgba(59, 89, 152, 0.75)); 
                animation-play-state: paused;
            }
            /* Menjaga perspektif 3D: objek belakang tetap di belakang objek depan saat hover */
            .hotspot.layer-belakang:hover { z-index: 8; }
            .hotspot.layer-tengah:hover { z-index: 15; }
            .hotspot.layer-depan:hover { z-index: 25; }

            .hotspot:hover .hotspot-label {
                opacity: 1;
                transform: translate(-50%, 0) scale(1);
            }
            .hotspot:hover .hotspot-label-right {
                opacity: 1;
                transform: translate(0, 0) scale(1);
            }
        }

        /* Efek Tekan / Ketuk (Berlaku di HP maupun Komputer) */
        .hotspot:active { 
            transform: scale(0.96); 
            filter: drop-shadow(0 0 4px rgba(255, 255, 255, 1))
                    drop-shadow(0 0 15px rgba(59, 89, 152, 0.9)); 
            animation-play-state: paused;
        }

        .kedap-container { position: relative; width: 100%; height: 100%; overflow: hidden; z-index: 15; pointer-events: none; }
        .scanner-line {
            position: absolute; left: 18%; width: 64%; height: 3px;
            background: linear-gradient(90deg, transparent, rgba(255, 253, 249, 0.95), transparent); 
            box-shadow: 0 0 12px rgba(59, 89, 152, 0.75); z-index: 15;
            animation: scannerMove 3.4s infinite ease-in-out; pointer-events: none;
        }

        /* --- SISTEM OVERLAY / MODAL (STANDAR KIOSK 864x1536) --- */
        .overlay-mask { 
            position: absolute; 
            inset: 0; 
            background: rgba(0,0,0,0.85); 
            display: none; justify-content: center; align-items: center; 
            z-index: 9999; backdrop-filter: blur(8px); 
        }
        
        .overlay-container { 
            width: 864px; height: 1536px; /* Ukuran statis agar komponen anak rapi */
            background: #FAF6ED; /* Warna Krem Premium */
            border-radius: 40px; 
            position: relative; overflow: hidden; display: none; 
            flex-direction: column; 
            box-shadow: 0 0 50px rgba(0,0,0,0.5);
        }

        /* Menyembunyikan Scrollbar Bawaan namun tetap bisa discroll */
        .content-scroll { 
            padding: 0; 
            overflow-y: auto; flex-grow: 1; 
            scrollbar-width: none; scroll-behavior: smooth;
        }
        .content-scroll::-webkit-scrollbar { display: none; }

        /* Z-Index Management */
        .layer-bg { z-index: 1; }
        .layer-belakang { z-index: 5; }
        .layer-tengah { z-index: 10; }
        .layer-depan { z-index: 20; } 
    </style>
</head>
<body>

    <div id="homepage-canvas">
        <img src="${basePath}/Latar2.png" alt="Interior Lantai 2" class="bg-illustration layer-bg" fetchpriority="high" onerror="this.src='https://placehold.co/1080x1920/F7F3EE/333?text=Background+Lantai+2'">

        <#-- 1. RAK ATAS (Koleksi -> Buka Overlay) -->
        <button class="hotspot w-[992px] h-[502px] left-[75px] top-[152px] layer-belakang" onclick="openOverlay('section-collections')">
            <span class="hotspot-label">Katalog Koleksi</span>
            <img src="${basePath}/rak2.png" alt="Rak Atas" decoding="async" class="w-full h-full object-contain" onerror="this.style.display='none'">
        </button>

        <#-- 2. SOUNDPROOF POD (Audio -> Buka Overlay) -->
        <button class="hotspot w-[488px] h-[647px] left-[499px] top-[765px] layer-belakang" onclick="openOverlay('section-audio')">
            <span class="hotspot-label">Audio &amp; Podcast</span>
            <div class="absolute inset-0 z-5">
                <img src="${basePath}/headphone2.png" alt="Soundproof Pod" decoding="async" class="w-full h-full object-contain" onerror="this.style.display='none'">
            </div>
            <div class="absolute inset-0 z-6 overflow-hidden">
                <div class="scanner-line"></div> 
            </div>
        </button>

        <#-- 3. RAK SAMPING (Statis) -->
        <img src="${basePath}/rakkanan.png" class="absolute w-[80px] h-[690px] left-[987px] top-[722px] layer-tengah pointer-events-none" alt="Rak Samping" decoding="async" onerror="this.style.display='none'">

        <#-- 4. LIFT (Ke Lantai 1) -->
        <button class="hotspot w-[384px] h-[600px] left-[86px] top-[815px] layer-belakang" onclick="location.href='${berandaUrl! '/home'}'">
            <span class="hotspot-label">Ke Lantai 1</span>
            <img src="${basePath}/lift2.png" alt="Lift" decoding="async" class="w-full h-full object-contain" onerror="this.style.display='none'">
        </button>

        <#-- 5. AREA BACA (Fasilitas -> Buka Overlay) -->
        <button class="hotspot w-[676.20px] h-[518.65px] left-[301px] top-[1181px] layer-depan" onclick="openOverlay('section-facilities')">
            <span class="hotspot-label hotspot-label-lower">Fasilitas Ruang Baca</span>
            <img src="${basePath}/meja2.png" alt="Area Baca" decoding="async" class="w-full h-full object-contain" onerror="this.style.display='none'">
        </button>
        
        <#-- 6. KOTAK SUARA (Voting -> Buka Overlay) -->
        <button class="hotspot w-[240px] h-[384px] left-[857px] top-[1555px] layer-depan" onclick="openOverlay('section-voting')">
            <span class="hotspot-label hotspot-label-right">Kotak Aspirasi</span>
            <img src="${basePath}/kotaksuara2.png" alt="Kotak Suara" decoding="async" class="w-full h-full object-contain" onerror="this.style.display='none'">
        </button>

        <#-- 7. TANAMAN (Statis) -->
        <img src="${basePath}/tanaman1.png" class="absolute w-[320px] h-[674px] left-0 top-[1218px] layer-depan pointer-events-none" alt="Tanaman" decoding="async" onerror="this.style.display='none'">

        <#-- ========================================================== -->
        <#-- SISTEM MODAL / OVERLAY WADAH FRAGMENT LANTAI 2 -->
        <#-- ========================================================== -->
        <div id="overlay-mask" class="overlay-mask" onclick="closeAllOverlays()">
            
            <#-- Overlay Koleksi (Rak Atas) -->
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

            <#-- Overlay Audio (Soundproof Pod) -->
            <div id="section-audio" class="overlay-container" onclick="event.stopPropagation()">
                <div class="absolute top-8 right-10 text-[60px] font-bold cursor-pointer text-[#1e293b] hover:text-red-600 transition-all z-[1000] leading-none" onclick="closeAllOverlays()">&times;</div>
                <div class="content-scroll">
                    <#attempt>
                        <#include "audio.ftl">
                    <#recover>
                        <div class="p-20 text-center flex flex-col items-center justify-center h-full">
                            <i class="fas fa-headphones text-6xl text-slate-300 mb-6"></i>
                            <h2 class="text-4xl font-bold text-[#3B5998] mb-4">Audio & Podcast</h2>
                            <p class="text-xl text-slate-600">File <code class="bg-slate-200 px-2 rounded">audio.ftl</code> belum ditemukan di folder template atau gagal dimuat.</p>
                        </div>
                    </#attempt>
                </div>
            </div>

            <#-- Overlay Fasilitas (Area Baca) -->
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

            <#-- Overlay Voting (Kotak Suara) -->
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

    <script>
        // --- Fungsi Buka/Tutup Overlay ---
        function openOverlay(id) { 
            const containers = document.querySelectorAll('.overlay-container'); 
            containers.forEach(c => c.style.display = 'none');

            document.getElementById('overlay-mask').style.display = 'flex'; 
            document.getElementById(id).style.display = 'flex'; 
        }
        
        function closeAllOverlays() { 
            document.getElementById('overlay-mask').style.display = 'none'; 
            const containers = document.querySelectorAll('.overlay-container'); 
            containers.forEach(c => c.style.display = 'none'); 

            // --- PEMBARUAN KRUSIAL: Mematikan audio saat overlay ditutup ---
            if (typeof window.stopAudioFragment === "function") {
                window.stopAudioFragment();
            } 
            else if (typeof stopAudio === "function") {
                stopAudio();
            }
        }

        // --- Skala Dinamis Stabil (1080x1920) ---
        function scaleCanvas() {
            const canvas = document.getElementById('homepage-canvas');
            if (!canvas) return;
            const scale = Math.min(window.innerWidth / 1080, window.innerHeight / 1920);
            canvas.style.transform = "translate(-50%, -50%) scale(" + scale + ")";
        }
        window.addEventListener('load', scaleCanvas);
        window.addEventListener('resize', scaleCanvas);
        setTimeout(scaleCanvas, 100); 
    </script>
</body>
</html>