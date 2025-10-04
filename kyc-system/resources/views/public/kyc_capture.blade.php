@extends('layouts.app')

@section('content')
<div class="kyc-wrapper">
    <div class="kyc-progress">
        <div id="kyc-progress-text">Step 1 of {{ count($form->fields) }}</div>
        <div class="kyc-progress-bar"><div id="kyc-progress-fill"></div></div>
    </div>

    <h1 class="kyc-title">{{ $form->title }}</h1>
    <p class="kyc-subtitle">Follow the steps and capture required images.</p>

    <form method="POST" action="{{ route('kyc.submit', $form->slug) }}" enctype="multipart/form-data" id="kycForm">
        @csrf

        @foreach($form->fields as $i => $f)
            @php($key = $f['key'])
            <div class="kyc-step" id="step_{{ $i }}" style="{{ $i !== 0 ? 'display:none;' : '' }}">
                <h2 class="kyc-step-title">
                    {{ $f['label'] }}
                    @if(($f['required']??false)) <span class="kyc-required">(required)</span> @endif
                </h2>

                <div class="kyc-camera-box">
                    <video id="video_{{ $key }}" playsinline autoplay muted class="kyc-video"></video>
                    <canvas id="canvas_{{ $key }}" width="1280" height="720" style="display:none"></canvas>
                </div>

                <!--<img id="preview_{{ $key }}" class="kyc-preview" alt="preview {{ $key }}" />-->

                <input type="file" accept="image/*" 
                       name="images[{{ $key }}]" id="file_{{ $key }}" style="display:none"
                       onchange="handleUploadPreview(event,'{{ $key }}')" />

           <div class="kyc-preview-wrapper" style="position:relative; display:inline-block; max-width:200px; margin-bottom:10px;">
    <img id="preview_{{ $key }}" style="display:none; width:100%; border-radius:8px;">
    <button type="button" id="captureBtn_{{ $key }}" 
            onclick="switchToCamera('{{ $key }}')" 
            style="display:none;"
            class="kyc-remove-btn">×</button>
</div>

                <div class="kyc-btn-group">
                    <button type="button" class="kyc-btn kyc-btn-secondary" onclick="capture('{{ $key }}')">Capture</button>
                    <button type="button" class="kyc-btn kyc-btn-primary" onclick="switchCam('{{ $key }}')">Switch Camera</button>
                </div>

                <p class="kyc-alt-text">
                    Or <a href="javascript:void(0)" onclick="document.getElementById('file_{{ $key }}').click()">upload from device</a>
                </p>

                <div class="kyc-nav">
                    {{-- Removed PREVIOUS button --}}
                    @if($i < count($form->fields)-1)
                        <button type="button" class="kyc-btn kyc-btn-primary" onclick="goNext({{ $i+1 }}, '{{ $key }}')">Next →</button>
                    @else
                        <button type="submit" class="kyc-btn kyc-btn-success" onclick="return validateBeforeSubmit('{{ $key }}')">Submit</button>
                    @endif
                </div>
            </div>
        @endforeach
    </form>
</div>

<!-- Overlay shown when auto-start is blocked -->
<div id="cam-permission-overlay" style="display:none;">
    <div class="overlay-card">
        <div class="overlay-title">Enable camera</div>
        <div class="overlay-text">Tap "Enable" to allow camera access for capturing documents (required).</div>
        <div style="margin-top:12px;">
            <button id="overlay-enable-btn" class="kyc-btn kyc-btn-primary">Enable Camera</button>
        </div>
        <div style="margin-top:10px;font-size:13px;color:#666;">If this doesn't work, make sure this page is served over HTTPS and camera access is allowed in browser settings.</div>
    </div>
</div>

<style>
.kyc-wrapper{max-width:480px;margin:0 auto;padding:15px}
.kyc-title{text-align:center;margin-bottom:6px;font-size:20px;font-weight:700}
.kyc-subtitle{text-align:center;color:#6b7280;margin-bottom:15px}
p.kyc-alt-text{text-align:center;text-decoration:underline;font-weight:500}
.kyc-step-title{font-size:18px;text-align:center;margin-bottom:10px}
.kyc-required{color:#dc2626;margin-left:6px}
.kyc-camera-box{width:100%;border-radius:10px;overflow:hidden;margin-bottom:10px;background:#000}
.kyc-video{width:100%;height:auto;border-radius:10px;background:#000}
.kyc-preview{width:100%;border-radius:10px;border:1px solid #ddd;margin-bottom:10px;display:none}
.kyc-btn-group{display:flex;justify-content:center;gap:10px;margin-bottom:12px;flex-wrap:wrap}
.kyc-btn{flex:1;padding:12px;border-radius:8px;border:none;font-size:14px;font-weight:600;cursor:pointer}
.kyc-btn-primary{background:#2563eb;color:#fff}
.kyc-btn-secondary{background:#6b7280;color:#fff}
.kyc-btn-success{background:#16a34a;color:#fff}
.kyc-nav{margin-top:15px;display:flex;justify-content:flex-end}
.kyc-progress{margin-bottom:15px}
.kyc-progress-bar{background:#e5e7eb;border-radius:6px;height:6px;overflow:hidden}
#kyc-progress-fill{background:#2563eb;height:100%;width:0%;transition:width .3s}
#kyc-progress-text{text-align:right;color:#374151;margin-bottom:6px}
#cam-permission-overlay{position:fixed;inset:0;display:flex;align-items:center;justify-content:center;background:rgba(0,0,0,0.45);z-index:9999}
.overlay-card{background:#fff;padding:18px;border-radius:12px;max-width:320px;text-align:center;box-shadow:0 8px 30px rgba(0,0,0,0.2)}
.overlay-title{font-size:18px;font-weight:700;margin-bottom:6px}
.overlay-text{font-size:14px;color:#444}
.kyc-remove-btn {    position: absolute;    top: 5px; left: 5px; background: rgb(37 99 235); color: #fff; border: none; border-radius: 50%; width: 24px; height: 24px; font-weight: bold; cursor: pointer;
    display: none; /* hidden by default */
    z-index: 10;
    line-height: 20px;
    text-align: center;
}

</style>

<script>
const streams = {};
const facingModes = {};
let currentStepIndex = 0;

function showStep(i){
    document.querySelectorAll('.kyc-step').forEach(s => s.style.display='none');
    const stepEl = document.getElementById('step_'+i);
    if(!stepEl) return;
    stepEl.style.display = 'block';
    currentStepIndex = i;

    const total = {{ count($form->fields) }};
    const percent = ((i+1)/total)*100;
    document.getElementById('kyc-progress-fill').style.width = percent + '%';
    document.getElementById('kyc-progress-text').innerText = `Step ${i+1} of ${total}`;

    Object.keys(streams).forEach(k => stopCam(k));

    const video = stepEl.querySelector('video[id^="video_"]');
    if(video){
        const key = video.id.replace('video_','');
        startCam(key).catch(err => {
            console.warn('Auto-start failed', err);
            showPermissionOverlay();
        });
    }
}

async function startCam(key){
    stopCam(key);
    const facing = facingModes[key] || 'environment';
    const constraints = { video:{ facingMode:{ideal:facing}, width:{ideal:1280}, height:{ideal:720}}, audio:false };
    const stream = await navigator.mediaDevices.getUserMedia(constraints);
    streams[key] = stream;
    const video = document.getElementById('video_'+key);
    video.srcObject = stream;
    await video.play().catch(()=>{});
    hidePermissionOverlay();
}

function stopCam(key){
    const s = streams[key];
    if(s){ try{s.getTracks().forEach(t=>t.stop());}catch(e){} delete streams[key]; }
    const video = document.getElementById('video_'+key);
    if(video) video.srcObject = null;
}

function switchCam(key){
    facingModes[key] = (facingModes[key]==='user')?'environment':'user';
    startCam(key);
}

function capture(key){
    const video=document.getElementById('video_'+key);
    if(!video||!video.srcObject){ alert('Camera not active.'); return; }
    const canvas=document.getElementById('canvas_'+key);
    const ctx=canvas.getContext('2d');
    const w=video.videoWidth||canvas.width, h=video.videoHeight||canvas.height;
    canvas.width=w; canvas.height=h;
    ctx.drawImage(video,0,0,w,h);
    canvas.toBlob(blob=>{
        const file=new File([blob],key+'.jpg',{type:'image/jpeg'});
        const dt=new DataTransfer(); dt.items.add(file);
        const input=document.getElementById('file_'+key); input.files=dt.files;
        const preview=document.getElementById('preview_'+key);
        preview.src=URL.createObjectURL(blob); preview.style.display='block';
    },'image/jpeg',0.92);
}

function handleUploadPreview(event,key){
    const file=event.target.files&&event.target.files[0];
    if(!file) return;
    const preview=document.getElementById('preview_'+key);
    preview.src=URL.createObjectURL(file);
    preview.style.display='block';
     stopCam(key);
     
     document.getElementById('captureBtn_' + key).style.display = 'inline-block';

    // Reset/replace input to allow re-select
    const newInput = input.cloneNode(true);
    input.parentNode.replaceChild(newInput, input);
    newInput.addEventListener('change', (e) => handleUploadPreview(e, key));
}
function switchToCamera(key) {
    // Remove uploaded image preview
    const preview = document.getElementById('preview_' + key);
    preview.src = '';
    preview.style.display = 'none';

    // Hide "Capture from Camera" button
    document.getElementById('captureBtn_' + key).style.display = 'none';

    // Restart camera
    startCam(key).catch(err => {
        console.error("Camera restart failed:", err);
        alert("Unable to reopen camera. Please allow camera permissions.");
    });
}

function hasCaptured(key){
    const preview=document.getElementById('preview_'+key);
    return preview && preview.src && preview.src.length>0;
}

function goNext(nextIndex,key){
    if(!hasCaptured(key)){ alert("Please capture or upload before proceeding."); return; }
    showStep(nextIndex);
}

function validateBeforeSubmit(key){
    if(!hasCaptured(key)){ alert("Please capture or upload before submitting."); return false; }
    return true;
}

function showPermissionOverlay(){document.getElementById('cam-permission-overlay').style.display='flex';}
function hidePermissionOverlay(){document.getElementById('cam-permission-overlay').style.display='none';}

window.addEventListener('DOMContentLoaded',()=>{
    showStep(0);
    document.getElementById('overlay-enable-btn').addEventListener('click',async()=>{
        hidePermissionOverlay();
        try{
            const stepEl=document.getElementById('step_'+currentStepIndex);
            const video=stepEl.querySelector('video[id^="video_"]');
            if(video){ const key=video.id.replace('video_',''); await startCam(key); }
        }catch(err){ alert('Could not access camera.'); }
    });
});
window.addEventListener('pagehide',()=>{Object.keys(streams).forEach(k=>stopCam(k));});
</script>
@endsection
