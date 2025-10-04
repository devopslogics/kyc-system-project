@extends('layouts.app')

@section('content')
<style>
    /* Wrapper */
    .page-wrapper {
        max-width: 1200px;
        margin: 0 auto;
        padding: 12px 0;
    }
.page-title-showcase {
    padding-bottom: 20px;
}
   .page-wrapper h1 {
        font-size: 28px;
        font-weight: 700;
        margin-bottom: 12px;
        color: #1f2937;
    }
    .page-wrapper p a {
        color: #2563eb;
        text-decoration: none;
        word-break: break-all;
    }
    .page-wrapper p a:hover {
        text-decoration: underline;
    }

    /* Card */
    .page-wrapper .card {
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 4px 14px rgba(0,0,0,.06);
        padding: 20px;
        margin-bottom: 28px;
        border: 1px solid #eef2f7;
    }
    .page-wrapper .card h3 {
        font-size: 18px;
        font-weight: 600;
        margin-bottom: 16px;
        border-bottom: 1px solid #f1f5f9;
        padding-bottom: 6px;
        color: #374151;
    }

    /* Fields */
   .page-wrapper .card ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }
   .page-wrapper .card ul li {
        padding: 10px 0;
        border-bottom: 1px dashed #e5e7eb;
        font-size: 14px;
    }
    .page-wrapper .card ul li:last-child {
        border-bottom: none;
    }
    .page-wrapper .muted {
        font-size: 12px;
        color: #6b7280;
    }

    /* Submissions */
   .page-wrapper .submission {
        border: 1px solid #e5e7eb;
        border-radius: 12px;
        padding: 16px;
        margin-bottom: 18px;
        background: #fafafa;
    }
    .page-wrapper .submission strong {
        font-weight: 600;
        color: #111827;
    }
   .page-wrapper .submission-meta {
        font-size: 13px;
        color: #6b7280;
        margin-left: 4px;
    }

    /* Grid */
   .page-wrapper .grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(230px, 1fr));
        gap: 16px;
    }

    /* Image box */
    .page-wrapper .grid div {
        background: #fff;
        border: 1px solid #e5e7eb;
        border-radius: 10px;
        padding: 10px;
        box-shadow: 0 2px 6px rgba(0,0,0,.04);
    }
    .page-wrapper .grid div img {
        width: 100%;
        height: auto;
        max-height: 300px;
        object-fit: contain;
        border-radius: 6px;
        border: 1px solid #e5e7eb;
        background: #f9fafb;
    }
</style>

<div class="page-wrapper">
    <div class="page-title-showcase" >
      <h1>{{ $form->title }}</h1>
      <p><strong>Public Link:</strong>
        <a target="_blank" href="{{ route('kyc.show', $form->slug) }}">
            {{ route('kyc.show', $form->slug) }}
        </a>
      </p>
    </div>

    <div class="card">
        <h3>Fields</h3>
        <ul>
            @foreach($form->fields as $f)
                <li>
                    {{ $f['label'] }}
                    <span class="muted">(key: {{ $f['key'] }}, {{ ($f['required']??false) ? 'required' : 'optional' }})</span>
                </li>
            @endforeach
        </ul>
    </div>

    <div class="card">
        <h3>Submissions</h3>
        @foreach($form->submissions()->with('images')->latest()->get() as $sub)
            <div class="submission">
                <strong>Submission #{{ $sub->id }}</strong>
                <span class="submission-meta">— Ref: {{ $sub->reference ?? '—' }}</span>
                <span class="submission-meta">— {{ $sub->created_at->format('Y-m-d H:i') }}</span>

                <div class="grid" style="margin-top:12px;">
                    @foreach($sub->images as $img)
                        @php
                            $p = ltrim(preg_replace('#^public/#','',$img->path), '/');
                            $url = asset('storage/'.$p);
                        @endphp
                        <div>
                            <div class="muted">Field: {{ $img->field_key }}</div>
                            <img src="{{ $url }}" alt="{{ $img->field_key }}" loading="lazy">
            

                        </div>
                    @endforeach
                </div>
            </div>
        @endforeach
    </div>
</div>
@endsection
