<#-- =======================================================
     LOADING-PAGE.FTL - PANDUAN INTERAKSI & TRANSISI RUANG
     Kanvas: 1080x1920 (Selaras dengan Landing & Home Lantai 1)
     ======================================================= -->
<#assign basePath = (basePath!"/images/frontoffice")>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <link rel="icon" type="image/png" href="/images/backoffice/Ellipse 2.png">
    <title>${(pageTitle)!"Panduan - Graha Pusat Literasi Magetan"}</title>
    
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Lato:ital,wght@0,400;0,700;0,900;1,400&family=Gelasio:ital,wght@0,400;0,700;1,400;1,600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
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

        /* Kanvas 1080x1920 agar transisi ke home.ftl mulus tanpa lompatan ukuran */
        #loading-canvas {
            width: 1080px !important; 
            height: 1920px !important; 
            background: linear-gradient(180deg, #F9F4DC 0%, #F7F0CB 60%, #EFE5B4 100%);
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(1);
            transform-origin: center center; 
            box-shadow: 0 0 100px rgba(0,0,0,0.85);
            display: flex; 
            flex-direction: column; 
            align-items: center; 
            justify-content: space-between;
            overflow: hidden;
            will-change: transform;
        }

        /* Tekstur kertas & Batik Pring Sedapur tipis */
        #loading-canvas::before {
            content: "";
            position: absolute;
            inset: 0;
            background-image: url('${batikPath!"/images/frontoffice/batikspring.png"}');
            background-size: 520px;
            background-repeat: repeat;
            opacity: 0.06;
            mix-blend-mode: multiply;
            pointer-events: none;
            z-index: 1;
        }

        /* Watermark Logo Halus di Latar Belakang */
        #loading-canvas::after {
            content: ""; 
            position: absolute; 
            inset: 0; 
            z-index: 2; 
            pointer-events: none;
            background-image: url('${(logoPath)!"/images/frontoffice/logo.png"}'); 
            background-repeat: no-repeat; 
            background-position: center 48%;
            background-size: 135% auto; 
            opacity: 0.09; 
            mix-blend-mode: multiply;
        }

        .z-content { position: relative; z-index: 10; width: 100%; }

        /* Animasi Ilustrasi Cara Ketuk Objek */
        @keyframes pulseRing {
            0% { transform: scale(0.85); opacity: 0.85; }
            70% { transform: scale(1.45); opacity: 0; }
            100% { transform: scale(1.45); opacity: 0; }
        }
        @keyframes tapMotion {
            0%, 100% { transform: translate(0, 0) scale(1); }
            45% { transform: translate(-8px, -10px) scale(0.9); }
            60% { transform: translate(-8px, -10px) scale(0.9); }
        }
        @keyframes fillProgress {
            0% { width: 0%; }
            100% { width: 100%; }
        }

        .animate-ring { animation: pulseRing 2s infinite ease-out; }
        .animate-tap { animation: tapMotion 2s infinite ease-in-out; }
        .animate-progress { animation: fillProgress 3s linear forwards; }
    </style>
</head>
<body>
    <div id="loading-canvas">
        
        <#-- HEADER KECIL: Identitas Institusi -->
        <div class="z-content pt-28 flex flex-col items-center text-center">
            <span class="text-[#6B8A7A] font-bold uppercase tracking-[0.35em] text-2xl">
                Graha Pusat Literasi Kabupaten Magetan
            </span>
            <div class="w-24 h-[3px] bg-[#6B8A7A]/50 rounded-full mt-4"></div>
        </div>

        <#-- KARTU PANDUAN UTAMA (Jernih & Tidak Bertabrakan dengan Watermark) -->
        <div class="z-content px-16 flex justify-center">
            <div class="w-full max-w-[840px] bg-[#FFFDF7]/95 border-[3px] border-[#6B8A7A]/60 rounded-[48px] px-16 py-20 shadow-[0_30px_70px_rgba(42,50,95,0.14)] flex flex-col items-center text-center">
                
                <#-- Lencana Atas -->
                <div class="bg-[#3B5998]/10 text-[#3B5998] px-8 py-2.5 rounded-full font-bold text-2xl tracking-[0.2em] uppercase mb-8">
                    <i class="fas fa-compass mr-2"></i>Petunjuk Ruang
                </div>

                <#-- Judul Panduan (Gelasio Serif agar selaras dengan tema literasi) -->
                <h1 class="font-gelasio text-[#2A325F] text-[84px] font-bold tracking-[0.12em] uppercase leading-tight mb-12">
                    ${(content.title)!"PANDUAN"}
                </h1>

                <#-- Demonstrasi Visual Cara Ketuk Furnitur -->
                <div class="relative w-48 h-48 mb-12 flex items-center justify-center">
                    <div class="absolute w-32 h-32 rounded-full border-4 border-[#3B5998]/50 animate-ring"></div>
                    <div class="w-32 h-32 rounded-3xl bg-[#F7F3EE] border-2 border-[#6B8A7A] shadow-inner flex items-center justify-center">
                        <i class="fas fa-book-open text-5xl text-[#567565]"></i>
                    </div>
                    <div class="absolute -bottom-2 -right-1 w-16 h-16 rounded-full bg-[#3B5998] text-[#F7F3EE] flex items-center justify-center shadow-lg border-2 border-white animate-tap">
                        <i class="fas fa-hand-pointer text-3xl"></i>
                    </div>
                </div>

                <#-- Instruksi & Ucapan -->
                <p class="text-[#2A325F] text-[44px] font-gelasio font-bold leading-snug mb-4">
                    ${(content.instruction)!"Klik objek yang ada dalam gambar"}
                </p>
                <p class="text-[#567565] text-3xl font-gelasio italic mb-14">
                    ${(content.greeting)!"Selamat Membaca & Menjelajahi Ruang Literasi"}
                </p>

                <#-- Indikator Progres Masuk ke Lantai 1 -->
                <div class="w-full max-w-[540px]">
                    <div class="w-full h-3.5 bg-[#EAE2C6] rounded-full overflow-hidden p-0.5 border border-[#6B8A7A]/30">
                        <div class="h-full bg-gradient-to-r from-[#6B8A7A] to-[#3B5998] rounded-full animate-progress"></div>
                    </div>
                    <p class="text-[#5C5C5C] text-xl tracking-widest uppercase font-bold mt-4">
                        Menyiapkan Ruang Utama...
                    </p>
                </div>

            </div>
        </div>

        <#-- FOOTER: Cap Salam Literasi -->
        <div class="z-content pb-32 flex flex-col items-center">
            <div class="bg-[#567565] py-5 px-16 shadow-xl rounded-full border-2 border-[#F7F3EE]/80">
                <span class="text-[#F7F3EE] text-3xl font-gelasio font-bold tracking-[0.28em] uppercase">
                    ${(content.slogan)!"Salam Literasi"}
                </span>
            </div>
        </div>

    </div>

    <script>
        function updateLayout() {
            const canvas = document.getElementById('loading-canvas');
            if (!canvas) return;
            const scale = Math.min(window.innerWidth / 1080, window.innerHeight / 1920); 
            canvas.style.transform = "translate(-50%, -50%) scale(" + scale + ")";
        }
        window.addEventListener('load', updateLayout);
        window.addEventListener('resize', updateLayout);
        setTimeout(updateLayout, 100);

        document.addEventListener('DOMContentLoaded', () => {
            setTimeout(() => { window.location.href = '/home'; }, 3000);
        });
    </script>
</body>
</html>