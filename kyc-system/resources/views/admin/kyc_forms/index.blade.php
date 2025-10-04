@extends('layouts.app')

@section('content')
<h1>KYC Forms</h1>
<a class="btn" href="{{ route('admin.kyc_forms.create') }}">+ New KYC Form</a>

<ul style="margin-top:16px;">
    @forelse($forms as $f)
        <li>
            {{ $f->title }} — 
            <a target="_blank" href="{{ route('kyc.show', $f->slug) }}">Public Link</a> — 
            <a href="{{ route('admin.kyc_forms.show', $f) }}">View</a>
        </li>
    @empty
        <li>No forms yet.</li>
    @endforelse
</ul>

{{ $forms->links() }}
@endsection
