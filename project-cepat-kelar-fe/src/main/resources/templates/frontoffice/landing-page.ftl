<#-- =======================================================
     LANDING-PAGE.FTL - GRAHA PUSAT LITERASI KABUPATEN MAGETAN
     Konsep: Bersih Tanpa Menu, 1 CTA Tunggal, Nuansa Magetan
     ======================================================= -->
<#assign basePath = (basePath!"/images/frontoffice")>
<#assign defaultDomain = "https://grahaliterasimagetan.my.id">
<#assign siteUrl = (canonicalUrl!defaultDomain)>
<#assign ogImgUrl = (ogImageUrl!(siteUrl + "/images/frontoffice/profil.png"))>
<#assign metaDesc = (metaDescription!"Jelajah Ruang Literasi digital Graha Pusat Literasi Kabupaten Magetan, Dinas Kearsipan dan Perpustakaan Kabupaten Magetan di Plaosan, Magetan. Temukan katalog koleksi, audio, berita, agenda, dan ruang interaksi literasi.")>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <meta name="description" content="${metaDesc?html}">
    <meta name="keywords" content="Graha Pusat Literasi Magetan, Jelajah Ruang Literasi, Perpustakaan Magetan, Dinas Kearsipan dan Perpustakaan Kabupaten Magetan, Katalog Buku Magetan, Literasi Plaosan">
    <meta name="robots" content="index, follow">
    <link rel="canonical" href="${siteUrl?html}/">

    <#-- Open Graph / Media Sosial -->
    <meta property="og:type" content="website">
    <meta property="og:locale" content="id_ID">
    <meta property="og:site_name" content="Graha Pusat Literasi Kabupaten Magetan">
    <meta property="og:title" content="${(pageTitle!"Graha Pusat Literasi Kabupaten Magetan — Jelajah Ruang Literasi")?html}">
    <meta property="og:description" content="${metaDesc?html}">
    <meta property="og:url" content="${siteUrl?html}/">
    <meta property="og:image" content="${ogImgUrl?html}">

    <#-- Twitter Card -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="${(pageTitle!"Graha Pusat Literasi Kabupaten Magetan — Jelajah Ruang Literasi")?html}">
    <meta name="twitter:description" content="${metaDesc?html}">
    <meta name="twitter:image" content="${ogImgUrl?html}">

    <link rel="icon" type="image/png" href="/images/backoffice/Ellipse 2.png">
    <title>${(pageTitle!"Graha Pusat Literasi Kabupaten Magetan — Jelajah Ruang Literasi")?html}</title>

    <#-- JSON-LD Structured Data: Library -->
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "Library",
      "name": "Graha Pusat Literasi Kabupaten Magetan",
      "description": "Layanan dan ruang eksplorasi literasi digital Graha Pusat Literasi Kabupaten Magetan.",
      "url": "${siteUrl?js_string}",
      "parentOrganization": {
        "@type": "GovernmentOrganization",
        "name": "Dinas Kearsipan dan Perpustakaan Kabupaten Magetan"
      },
      "address": {
        "@type": "PostalAddress",
        "streetAddress": "Jl. Raya Sarangan Km 10, Plaosan",
        "addressLocality": "Kabupaten Magetan",
        "addressRegion": "Jawa Timur",
        "addressCountry": "ID"
      }
    }
    </script>
    
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Lato:ital,wght@0,400;0,700;0,900;1,400&family=Gelasio:ital,wght@0,500;0,700;1,600;1,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* 1. DASAR TAMPILAN */
        body { 
            background: radial-gradient(circle at center, #2C302E 0%, #161817 100%);
            margin: 0; 
            height: 100vh; 
            width: 100vw;
            overflow: hidden; 
            position: relative;
            font-family: 'Lato', sans-serif;
            -webkit-font-smoothing: antialiased;
        }
        .font-gelasio { font-family: 'Gelasio', serif; }

        /* 2. KANVAS UTAMA (1080x1920 Presisi Kiosk & Mobile) */
        #canvas {
            width: 1080px !important;
            height: 1920px !important;
            background: linear-gradient(180deg, #F9F4DC 0%, #F7F0CB 55%, #EFE5B4 100%);
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(1);
            transform-origin: center center;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-shadow: 0 0 100px rgba(0,0,0,0.85);
            overflow: hidden;
            will-change: transform;
        }

        /* 3. TEKSTUR KERTAS & MOTIF BATIK PRING SEDAPUR HALUS */
        #canvas::before {
            content: "";
            position: absolute;
            inset: 0;
            background-image: url('${texturePath!"/images/frontoffice/tekstur-kertas.jpg"}'); 
            background-size: cover;
            background-repeat: no-repeat;
            opacity: 0.18; 
            mix-blend-mode: multiply; 
            pointer-events: none; 
            z-index: 1;
        }

        .batik-overlay {
            position: absolute;
            inset: 0;
            background-image: url('${batikPath!"/images/frontoffice/batikspring.png"}');
            background-size: 520px;
            background-repeat: repeat;
            opacity: 0.06;
            mix-blend-mode: multiply;
            pointer-events: none;
            z-index: 2;
        }

        /* Konten utama di atas dekorasi latar */
        header, main, footer { position: relative; z-index: 10; }

        /* Palet Warna Magetan */
        .text-deep-blue { color: #2A325F; }
        .text-lake-blue { color: #3B5998; }
        .text-bamboo-dark { color: #567565; }
        .bg-lake-blue { background-color: #3B5998; }

        /* Tombol CTA Tunggal Taktil (Mobile-First + Desktop Hover) */
        @keyframes ctaBreathing {
            0%, 100% { 
                transform: translateY(0) scale(1); 
                box-shadow: 0 14px 0 #263B6A, 0 24px 45px rgba(42, 50, 95, 0.32);
            }
            50% { 
                transform: translateY(-4px) scale(1.025); 
                box-shadow: 0 18px 0 #263B6A, 0 32px 55px rgba(59, 89, 152, 0.45);
            }
        }

        .cta-explore {
            animation: ctaBreathing 3.4s infinite ease-in-out;
            -webkit-tap-highlight-color: transparent;
            transition: transform 0.2s ease, box-shadow 0.2s ease, background-color 0.2s ease;
        }

        @media (hover: hover) and (pointer: fine) {
            .cta-explore:hover {
                animation-play-state: paused;
                background-color: #324C84;
                transform: translateY(-5px) scale(1.03);
                box-shadow: 0 19px 0 #20325A, 0 34px 60px rgba(59, 89, 152, 0.5);
            }
        }

        .cta-explore:active {
            animation-play-state: paused;
            transform: translateY(8px) scale(0.97) !important;
            box-shadow: 0 6px 0 #263B6A, 0 12px 25px rgba(42, 50, 95, 0.3) !important;
        }
    </style>
</head>
<body>

    <div id="canvas">
        <div class="batik-overlay"></div>

        <#-- DEKORASI HORIZON GUNUNG LAWU & BAMBU MAGETAN (SVG HALUS) -->
        <div class="absolute inset-x-0 bottom-0 h-[760px] pointer-events-none z-[3] overflow-hidden">
            <svg viewBox="0 0 1080 760" fill="none" xmlns="http://www.w3.org/2000/svg" class="w-full h-full object-cover">
                <#-- Siluet Gunung Lawu -->
                <path d="M-60 640 L260 270 L455 430 L680 210 L1140 640 L1140 760 L-60 760 Z" fill="#6B8A7A" fill-opacity="0.11"/>
                <path d="M120 680 L470 320 L740 500 L960 350 L1160 680 L1160 760 L120 760 Z" fill="#567565" fill-opacity="0.09"/>
                <#-- Bukit Kaki Gunung -->
                <path d="M0 590 Q280 510 560 585 T1080 565 L1080 760 L0 760 Z" fill="#6B8A7A" fill-opacity="0.14"/>
            </svg>
        </div>

        <#-- HEADER: Logo Kabupaten & Slogan (Tanpa Menu) -->
        <header class="w-full pt-28 px-20 flex items-center justify-between">
            <div class="flex items-center">
                <div class="w-28 h-28 flex items-center justify-center overflow-hidden">
                    <img src="${logoPath!"/images/frontoffice/logo.png"}" alt="Logo Kabupaten Magetan" class="w-full h-full object-contain mix-blend-multiply">
                </div>
                <div class="ml-7 border-l-2 border-[#6B8A7A]/40 pl-7">
                    <span class="block text-[#6B8A7A] text-xl font-bold uppercase tracking-[0.25em] mb-1">
                        Dinas Kearsipan &amp; Perpustakaan
                    </span>
                    <span class="text-deep-blue font-gelasio italic text-4xl tracking-wider font-medium">
                        ${(content.slogan)!"Salam Literasi"}
                    </span>
                </div>
            </div>
        </header>

        <#-- MAIN: Tipografi Utama + Bingkai Ilustrasi Gedung -->
        <main class="flex-1 flex flex-col items-center justify-center text-center px-14 -mt-6">
            
            <#-- Ornamen Garis & Titik -->
            <div class="flex items-center justify-center gap-5 w-full max-w-[740px] mb-10">
                <div class="h-[2px] flex-1 bg-gradient-to-r from-transparent to-[#2A325F]/30"></div>
                <span class="w-3 h-3 rotate-45 bg-[#6B8A7A]"></span>
                <div class="h-[2px] flex-1 bg-gradient-to-l from-transparent to-[#2A325F]/30"></div>
            </div>

            <h2 class="text-deep-blue font-bold uppercase tracking-[0.45em] text-4xl mb-4">
                ${(content.titlePart1)!"GRAHA PUSAT"}
            </h2>
            
            <h1 class="font-gelasio text-bamboo-dark font-bold text-[168px] italic tracking-tight leading-[0.95] drop-shadow-[0_4px_12px_rgba(86,117,101,0.18)]">
                ${(content.titlePart2)!"LITERASI"}
            </h1>
            
            <h2 class="text-deep-blue font-gelasio uppercase tracking-[0.38em] text-[42px] font-bold mt-7">
                ${(content.titlePart3)!"KABUPATEN MAGETAN"}
            </h2>

            <#-- BINGKAI GAMBAR GEDUNG (Otomatis memuat gedung.png atau fallback bangunan-copy-0.jpg) -->
            <div class="mt-14 relative w-[780px] h-[470px] rounded-t-[210px] rounded-b-[40px] p-4 bg-[#FFFDF7]/90 border-[3px] border-[#6B8A7A]/50 shadow-[0_25px_60px_rgba(42,50,95,0.16)]">
                <div class="w-full h-full rounded-t-[192px] rounded-b-[28px] overflow-hidden relative bg-[#EAE2C6]">
                    <img id="building-showcase"
                         src="${buildingPath!"/images/frontoffice/profil.png"}" 
                         onerror="if(!this.dataset.triedFallback){this.dataset.triedFallback='1';this.src='${basePath}/bangunan-copy-0.jpg';}else{this.src='${basePath}/bg.png';}"
                         alt="Gedung Graha Pusat Literasi Kabupaten Magetan" 
                         class="w-full h-full object-cover object-center">
                    <#-- Vignette lembut di bagian bawah gambar -->
                    <div class="absolute inset-x-0 bottom-0 h-24 bg-gradient-to-t from-[#2A325F]/25 to-transparent pointer-events-none"></div>
                </div>
                
                <#-- Lencana Lokasi Kecil di Bawah Bingkai -->
                <div class="absolute -bottom-6 left-1/2 -translate-x-1/2 bg-[#F7F3EE] border-2 border-[#6B8A7A] px-8 py-2.5 rounded-full shadow-md whitespace-nowrap">
                    <span class="text-[#2A325F] font-lato font-bold text-2xl tracking-wider">
                        <i class="fas fa-map-marker-alt text-[#6B8A7A] mr-2"></i>Plaosan &bull; Kabupaten Magetan
                    </span>
                </div>
            </div>
        </main>

        <#-- FOOTER: Satu Tombol CTA Tunggal -->
        <footer class="pt-10 pb-36 flex flex-col items-center">
            <a href="/loading" 
               class="cta-explore inline-flex items-center gap-6 bg-lake-blue text-[#F7F3EE] border-2 border-[#F7F3EE]/80 font-gelasio font-bold text-[42px] tracking-[0.08em] px-24 py-8 rounded-full">
                <span>${(content.buttonText)!"Mari Menjelajah"}</span>
                <i class="fas fa-arrow-right text-3xl"></i>
            </a>
        </footer>
    </div>

    <script>
        function updateScale() {
            const canvas = document.getElementById('canvas');
            if (!canvas) return;
            const scale = Math.min(window.innerWidth / 1080, window.innerHeight / 1920);
            canvas.style.transform = "translate(-50%, -50%) scale(" + scale + ")";
        }
        window.addEventListener('load', updateScale);
        window.addEventListener('resize', updateScale);
        setTimeout(updateScale, 100);
    </script>

</body>
</html>