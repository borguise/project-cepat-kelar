<#-- =======================================================
     VOTING.FTL - DETAIL CARD MODAL (MEMANJANG PENUH & TANPA SCROLL)
     ======================================================= -->

<style>
    .vote-main-container {
        width: 100%;
        height: 100%;
        background-color: #FAF6ED;
        position: relative;
        overflow-y: auto !important;
        scrollbar-width: none;
        display: block;
        -webkit-overflow-scrolling: touch;
        box-sizing: border-box;
    }
    .vote-main-container::-webkit-scrollbar { display: none; }

    .vote-batik-layer {
        position: absolute;
        top: 0; left: 0; right: 0;
        min-height: 100%;
        background-image: url('${batikPath!"/images/frontoffice/batikspring.png"}');
        background-size: 600px;
        opacity: 0.12;
        mix-blend-mode: multiply;
        pointer-events: none;
        z-index: 1;
    }

    .vote-sticky-header {
        position: sticky;
        top: 0;
        width: 100%;
        background-color: rgba(250, 246, 237, 0.95);
        backdrop-filter: blur(10px);
        padding: 48px 32px 28px 32px;
        text-align: center;
        z-index: 100;
        border-bottom: 1px solid rgba(0,0,0,0.05);
        box-sizing: border-box;
    }

    .vote-main-title {
        font-family: 'Gelasio', serif;
        color: #1F1F1F;
        font-size: 46px;
        font-weight: bold;
        margin: 0 0 12px 0;
    }
    .vote-main-desc {
        font-family: 'Lato', sans-serif;
        color: #5A6A5A;
        font-size: 22px;
        line-height: 1.45;
        max-width: 720px;
        margin: 0 auto;
    }

    .vote-white-wrapper {
        position: relative;
        z-index: 10;
        background: #FFFFFF;
        border-radius: 48px;
        margin: 36px 40px 100px 40px;
        padding: 40px 32px;
        box-shadow: 0 15px 40px rgba(0,0,0,0.03);
        box-sizing: border-box;
    }

    .vote-grid-layout {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 28px;
        width: 100%;
    }

    .vote-item-card {
        background: #FFFFFF;
        border-radius: 30px;
        border: 2px solid #E5E7EB;
        overflow: hidden;
        transition: all 0.25s ease;
        display: flex;
        flex-direction: column;
        box-shadow: 0 8px 20px rgba(0,0,0,0.02);
        position: relative;
        cursor: pointer;
    }
    .vote-item-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 14px 28px rgba(0,0,0,0.06);
    }

    .vote-item-card.selected-active {
        border-color: #EF4444;
        border-width: 3px;
        box-shadow: 0 14px 28px rgba(239, 68, 68, 0.12);
    }

    .vote-card-img-box {
        width: 100%;
        height: 300px;
        background-color: #F8FAFC;
        display: flex;
        justify-content: center;
        align-items: center;
        border-bottom: 1.5px solid #E5E7EB;
        position: relative;
    }
    .vote-card-img-box img { width: 100%; height: 100%; object-fit: cover; }
    .vote-icon-placeholder { font-size: 96px; color: #CBD5E1; }

    .vote-detail-pill {
        position: absolute;
        bottom: 14px;
        right: 14px;
        background: rgba(31, 31, 31, 0.72);
        backdrop-filter: blur(6px);
        color: #FFFFFF;
        font-family: 'Lato', sans-serif;
        font-size: 16px;
        font-weight: 600;
        padding: 7px 16px;
        border-radius: 999px;
        display: inline-flex;
        align-items: center;
        gap: 7px;
    }

    .vote-card-details {
        padding: 18px 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: #FFFFFF;
        min-height: 82px;
    }
    .vote-name {
        font-family: 'Inter', sans-serif;
        font-size: 26px;
        font-weight: 600;
        color: #1F1F1F;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
        max-width: 65%;
    }

    .vote-count-num {
        font-family: 'Inter', sans-serif;
        font-size: 26px;
        font-weight: 600;
        color: #1F1F1F;
        transition: color 0.25s;
    }
    .counter-active { color: #EF4444 !important; }

    .vote-heart-action {
        font-size: 34px;
        color: #1F1F1F;
        cursor: pointer;
        transition: transform 0.2s ease;
        padding: 4px;
    }
    .vote-heart-action.fas { color: #EF4444 !important; transform: scale(1.08); }

    /* =======================================================
       MODAL KARTU DETAIL VOTING (MEMANJANG PENUH & TANPA SCROLL)
       ======================================================= */
    .vote-detail-overlay {
        position: fixed;
        inset: 0;
        background: rgba(31, 31, 31, 0.64);
        backdrop-filter: blur(6px);
        z-index: 9999;
        display: none;
        align-items: center;
        justify-content: center;
        padding: 28px;
        box-sizing: border-box;
    }
    .vote-detail-overlay.active {
        display: flex;
    }

    .vote-detail-card {
        background: #FFFFFF;
        width: 100%;
        max-width: 720px;
        height: auto;
        max-height: none;
        border-radius: 36px;
        padding: 28px;
        box-sizing: border-box;
        display: flex;
        flex-direction: column;
        gap: 24px;
        box-shadow: 0 24px 56px rgba(0, 0, 0, 0.24);
        position: relative;
        overflow: visible;
        animation: popDetailCard 0.22s ease-out;
    }

    @keyframes popDetailCard {
        from { opacity: 0; transform: scale(0.96) translateY(10px); }
        to { opacity: 1; transform: scale(1) translateY(0); }
    }

    .vote-detail-close {
        position: absolute;
        top: 20px;
        right: 20px;
        width: 50px;
        height: 55px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.95);
        border: 1.5px solid #E5E7EB;
        color: #1F1F1F;
        font-size: 19px;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        z-index: 20;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    /* 1. Boks Gambar Item Memanjang / Lebih Tinggi */
    .vote-detail-showcase {
        width: 100%;
        min-height: 460px;
        height: auto;
        background: #FAF6ED;
        border-radius: 24px;
        border: 1.5px solid #EFE9DC;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 18px;
        box-sizing: border-box;
        overflow: visible;
    }
    .vote-detail-showcase img {
        width: 100%;
        max-height: 540px;
        object-fit: contain;
        border-radius: 16px;
        display: block;
    }

    /* 2. Boks Judul & Deskripsi Memanjang Penuh Tanpa Scroll */
    .vote-detail-content-box {
        background: #F7F3EE;
        border: 1.5px solid #EAE3D5;
        border-radius: 24px;
        padding: 32px 34px;
        min-height: 220px;
        box-sizing: border-box;
        display: flex;
        flex-direction: column;
        gap: 16px;
        overflow: visible;
    }

    .vote-detail-title {
        font-family: 'Gelasio', serif;
        font-size: 32px;
        font-weight: bold;
        color: #1F1F1F;
        margin: 0;
        line-height: 1.3;
    }

    .vote-detail-summary {
        font-family: 'Lato', sans-serif;
        font-size: 21px;
        line-height: 1.75;
        color: #374151;
        white-space: pre-line;
        margin: 0;
    }
</style>

<div class="vote-main-container">
    <div class="vote-batik-layer"></div>

    <header class="vote-sticky-header">
        <h1 class="vote-main-title">${(voting.name)!'Ayo berikan dukunganmu!'}</h1>
        <p class="vote-main-desc">
            <#if voting?? && voting.startDate?? && voting.endDate??>
                Periode pemilihan: ${voting.startDate} s.d. ${voting.endDate} - Ketuk kartu untuk melihat detail karya atau klik ikon hati untuk mendukung.
            <#else>
                Berikan suara untuk karya terbaik menurutmu dan jadilah saksi perjalanan juara di Graha Pusat Literasi Magetan.
            </#if>
        </p>
    </header>

    <div class="vote-white-wrapper">
        <#if voting?? && participants?? && (participants?size > 0)>
            <div class="vote-grid-layout">
                <#list participants as p>
                    <#assign resolvedImg = (p.imageUrl!p.coverImage)!''>
                    <div class="vote-item-card"
                         id="vCardItem-${p.id?c}"
                         data-id="${p.id?c}"
                         data-name="${(p.name!'')?html}"
                         data-summary="${(p.summary!'')?html}"
                         data-image="${resolvedImg?html}"
                         onclick="openVoteDetail(this)">
                        <div class="vote-card-img-box">
                            <#if resolvedImg?has_content>
                                <img src="${resolvedImg}" alt="${p.name!''}" onerror="this.style.display='none'; this.nextElementSibling.style.display='block';">
                                <i class="fas fa-user vote-icon-placeholder" style="display:none;"></i>
                            <#else>
                                <i class="fas fa-user vote-icon-placeholder"></i>
                            </#if>
                            <span class="vote-detail-pill">
                                <i class="fas fa-eye"></i> Detail
                            </span>
                        </div>
                        <div class="vote-card-details">
                            <span class="vote-name" title="${p.name!''}">${p.name!''}</span>
                            <div class="flex items-center gap-3">
                                <span class="vote-count-num" id="vNumDisplay-${p.id?c}">${(p.voteCount!0)?c}</span>
                                <i class="far fa-heart vote-heart-action" id="vHeartIcon-${p.id?c}" onclick="event.stopPropagation(); executeVoteAction('${p.id?c}', this)"></i>
                            </div>
                        </div>
                    </div>
                </#list>
            </div>
        <#else>
            <div class="flex flex-col items-center justify-center py-20 text-center gap-6">
                <div class="w-[160px] h-[160px] rounded-full bg-slate-100 flex items-center justify-center text-slate-300 text-[80px]">
                    <i class="fas fa-vote-yea"></i>
                </div>
                <div class="font-['Gelasio'] font-bold text-[36px] text-slate-800">
                    <#if voting??>Belum Ada Kandidat Terdaftar<#else>Belum Ada Pemilihan Aktif</#if>
                </div>
                <p class="font-['Lato'] text-[24px] text-slate-500 max-w-[600px]">
                    <#if voting??>
                        Daftar peserta untuk pemilihan "${voting.name!''}" sedang disiapkan oleh admin.
                    <#else>
                        Saat ini belum ada sesi pemilihan yang dipublikasikan. Silakan cek kembali beberapa saat lagi.
                    </#if>
                </p>
            </div>
        </#if>
    </div>
</div>

<!-- MODAL KARTU DETAIL VOTING -->
<div class="vote-detail-overlay" id="voteDetailModal" onclick="closeVoteDetail(event)">
    <div class="vote-detail-card" onclick="event.stopPropagation()">
        <button type="button" class="vote-detail-close" onclick="closeVoteDetail()" aria-label="Tutup">
            <i class="fas fa-times"></i>
        </button>

        <div class="vote-detail-showcase">
            <img id="modalDetailImg" src="" alt="" style="display:none;">
            <i id="modalDetailPlaceholder" class="fas fa-book-open vote-icon-placeholder"></i>
        </div>

        <div class="vote-detail-content-box">
            <h2 class="vote-detail-title" id="modalDetailTitle">Judul Karya</h2>
            <p class="vote-detail-summary" id="modalDetailSummary">Deskripsi karya akan tampil di sini.</p>
        </div>
    </div>
</div>

<script>
    const activeVotingId = "${(voting.id?c)!'0'}";

    const initialVoteData = {
        <#if participants?? && (participants?size > 0)>
            <#list participants as p>
                "${p.id?c}": ${(p.voteCount!0)?c}<#if p?has_next>,</#if>
            </#list>
        </#if>
    };

    let userVotedId = null;

    function openVoteDetail(cardEl) {
        const name = cardEl.getAttribute('data-name') || 'Tanpa Judul';
        const summary = cardEl.getAttribute('data-summary') || 'Belum ada keterangan tambahan untuk kandidat ini.';
        const image = cardEl.getAttribute('data-image') || '';

        document.getElementById('modalDetailTitle').innerText = name;
        document.getElementById('modalDetailSummary').innerText = summary;

        const imgEl = document.getElementById('modalDetailImg');
        const placeholderEl = document.getElementById('modalDetailPlaceholder');
        if (image) {
            imgEl.src = image;
            imgEl.alt = name;
            imgEl.style.display = 'block';
            placeholderEl.style.display = 'none';
        } else {
            imgEl.src = '';
            imgEl.style.display = 'none';
            placeholderEl.style.display = 'block';
        }

        document.getElementById('voteDetailModal').classList.add('active');
    }

    function closeVoteDetail(event) {
        if (event && event.target !== document.getElementById('voteDetailModal')) return;
        document.getElementById('voteDetailModal').classList.remove('active');
    }

    function executeVoteAction(id, element) {
        if (userVotedId === id || activeVotingId === '0') return;

        fetch('/voting/submit', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'entryId=' + encodeURIComponent(id) + '&votingId=' + encodeURIComponent(activeVotingId)
        })
        .then(response => {
            if (!response.ok) {
                return response.text().then(text => { throw new Error(text); });
            }
            return response.text();
        })
        .then(data => {
            if (userVotedId !== null) {
                const oldCard = document.getElementById('vCardItem-' + userVotedId);
                const oldNum = document.getElementById('vNumDisplay-' + userVotedId);
                if (oldCard) {
                    oldCard.classList.remove('selected-active');
                    const oldHeart = oldCard.querySelector('.vote-heart-action');
                    if (oldHeart) {
                        oldHeart.classList.replace('fas', 'far');
                    }
                    if (oldNum) {
                        oldNum.classList.remove('counter-active');
                        oldNum.innerText = initialVoteData[userVotedId] || 0;
                    }
                }
            }
        }

            const newCard = document.getElementById('vCardItem-' + id);
            const newNum = document.getElementById('vNumDisplay-' + id);
            const heartEl = element || document.getElementById('vHeartIcon-' + id);

            if (newCard && newNum) {
                newCard.classList.add('selected-active');
                if (heartEl) {
                    heartEl.classList.replace('far', 'fas');
                }
                newNum.classList.add('counter-active');

                const baseValue = initialVoteData[id] || 0;
                newNum.innerText = baseValue + 1;

                userVotedId = id;
            }
        })
        .catch(error => {
            console.error("Gagal menyimpan vote:", error);
            alert(error.message || "Gagal mencatat suara. Silakan coba lagi.");
        });
    }
</script>