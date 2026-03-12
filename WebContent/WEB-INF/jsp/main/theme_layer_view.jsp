<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <script type="text/javascript" src="/js/plugin/jquery/jquery-3.7.1.min.js"></script>
    <link rel="stylesheet" href="/js/plugin/ol_4/ol.css">
    <script src="/js/plugin/ol_4/ol.js"></script>
    <title>현장작동형도시침수예보플랫폼</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
		html, body { height: 100%; font-family: 'Malgun Gothic', '맑은 고딕', sans-serif; font-size: 13px; overflow: hidden; }
		.wrap { display: flex; height: 100%; }
		.icon-sidebar { width: 60px; background: #1a2f5a; display: flex; flex-direction: column; align-items: center; padding: 10px 0; gap: 4px; flex-shrink: 0; z-index: 10; }
		.icon-btn { width: 54px; padding: 8px 4px; border: none; background: transparent; color: #a0b4d0; cursor: pointer; display: flex; flex-direction: column; align-items: center; gap: 4px; font-family: inherit; font-size: 11px; border-radius: 6px; transition: background .15s, color .15s; line-height: 1.2; }
		.icon-btn svg { width: 26px; height: 26px; }
		.icon-btn:hover { background: rgba(255,255,255,0.08); color: #fff; }
		.icon-btn.active { background: rgba(255,255,255,0.12); color: #fff; }
		.func-panel { width: 220px; background: #fff; border-right: 1px solid #dce3ee; display: flex; flex-direction: column; overflow-y: auto; flex-shrink: 0; z-index: 9; }
		.func-panel::-webkit-scrollbar { width: 4px; }
		.func-panel::-webkit-scrollbar-thumb { background: #cdd5e0; border-radius: 2px; }
		.section-header { background: #c8d0df; padding: 7px 14px; font-size: 13px; font-weight: 700; color: #1a2f5a; letter-spacing: -0.2px; }
		.section-body { padding: 4px 0; }
		.toggle-row { display: flex; align-items: center; justify-content: space-between; padding: 8px 16px; font-size: 13px; color: #333; }
		.toggle { position: relative; width: 44px; height: 24px; flex-shrink: 0; }
		.toggle input { opacity: 0; width: 0; height: 0; }
		.toggle-slider { position: absolute; inset: 0; background: #b0bec5; border-radius: 24px; cursor: pointer; transition: .25s; }
		.toggle-slider::before { content: ''; position: absolute; width: 18px; height: 18px; border-radius: 50%; background: #fff; left: 3px; top: 3px; transition: .25s; box-shadow: 0 1px 3px rgba(0,0,0,0.25); }
		.toggle input:checked + .toggle-slider { background: #1a6fc4; }
		.toggle input:checked + .toggle-slider::before { transform: translateX(20px); }
		.map-area { flex: 1; position: relative; overflow: hidden; }
		.map_wrap { flex: 1; height: 100%; }
		#map_wrap { width: 100%; height: 100%; position: relative;}
    </style>
</head>
<body>

<script>
var map, emdSource;

var GEO_FORMAT = new ol.format.GeoJSON({
    dataProjection: 'EPSG:4326',
    featureProjection: 'EPSG:5181'
});

$(function() {

    var view = new ol.View({
        projection: ol.proj.get('EPSG:5181'),
        center: ol.proj.fromLonLat([126.9950, 37.5525, 54309]),
        zoom: 12,
        minZoom: 12,
        maxZoom: 22
    });

    emdSource = new ol.source.Vector({
        url: '/data/seoulEmdInfo.geojson',
        format: GEO_FORMAT
    });

    var emdLayer = new ol.layer.Vector({
        source: emdSource,
        style: new ol.style.Style({
            stroke: new ol.style.Stroke({ color: '#FE5D00', width: 1 })
        }),
        visible: false
    });

    var satellite = new ol.layer.Tile({
        name: 'satellite',
        visible: true,
        extent: [-20037508.3428, -20037508.3428, 20037508.3428, 20037508.3428],
        source: new ol.source.XYZ({
            url: 'https://xdworld.vworld.kr/2d/Satellite/service/{z}/{x}/{y}.jpeg'
        })
    });

    map = new ol.Map({
        target: 'map_wrap',
        layers: [satellite, emdLayer],
        view: view
    });

    $('#toggleEmd').on('change', function() {
        emdLayer.setVisible(this.checked);
    });

});
</script>




    <div class="wrap">

        <div class="icon-sidebar">
            <button class="icon-btn active">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7z" />
                    <circle cx="12" cy="9" r="2.5" />
                </svg>
                주제도
            </button>
            <button class="icon-btn">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M2 20c2-3 4-5 6-5s4 5 6 5 4-5 6-5" />
                    <path d="M2 14c2-3 4-5 6-5s4 5 6 5 4-5 6-5" />
                </svg>
                하천수위
            </button>
            <button class="icon-btn">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M20 17.58A5 5 0 0018 8h-1.26A8 8 0 104 16.25" />
                    <line x1="8" y1="16" x2="8" y2="21" />
                    <line x1="12" y1="19" x2="12" y2="21" />
                    <line x1="16" y1="16" x2="16" y2="21" />
                </svg>
                기상청강우
            </button>
            <button class="icon-btn">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <path d="M9.59 4.59A2 2 0 1111 8H2m10.59 11.41A2 2 0 1014 16H2m15.73-8.27A2.5 2.5 0 1119.5 12H2" />
                </svg>
                풍향풍속
            </button>
            <button class="icon-btn">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <rect x="3" y="3" width="18" height="18" rx="2" />
                    <path d="M3 9h18M9 21V9" />
                </svg>
                조위
            </button>
            <button class="icon-btn" style="margin-top:auto;">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                    <rect x="2" y="3" width="20" height="14" rx="2" />
                    <path d="M8 21h8M12 17v4" />
                    <path d="M6 7h4v6H6zM14 7h4v3h-4zM14 13h4" />
                </svg>
                데이터조회
            </button>
        </div>

        <div class="func-panel">

            <div class="section-header">시설주제도</div>
            <div class="section-body">
                <div class="toggle-row">
                    <span>도시침수 예보지점</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>하수관로</span>
                    <label class="toggle"><input type="checkbox" id="togglePipe"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>맨홀</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>빗물펌프장</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>빗물저류조</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>하천</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>반지하주택</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
            </div>

            <div class="section-header">침수주제도</div>
            <div class="section-body">
                <div class="toggle-row">
                    <span>침수흔적도</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>행정구역 구단위</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>행정구역 동단위</span>
                    <label class="toggle"><input type="checkbox" id="toggleEmd"><span class="toggle-slider"></span></label>
                </div>
                <div class="toggle-row">
                    <span>배수구역도</span>
                    <label class="toggle"><input type="checkbox"><span class="toggle-slider"></span></label>
                </div>
            </div>

        </div>

        <div class="map_wrap" id="map_wrap">
        </div>

    </div>

</body>
</html>