@extends('layouts.app')

@section('content')
<style>
    .kyc-dashboard-wrapper {
        max-width: 1200px;
        margin: 0 auto;
        padding:  20px 0;
    }
    .kyc-page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 24px;
    }
    .kyc-page-header h2 {
        font-weight: 700;
        font-size: 24px;
        color: #333;
    }
    .kyc-btn-generate {
        padding: 10px 18px;
        border-radius: 8px;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        color: #fff;
        font-weight: 600;
        border: none;
        transition: all 0.3s ease;
        text-decoration: none;
    }
    .kyc-btn-generate:hover {
        background: linear-gradient(135deg, #2575fc, #6a11cb);
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        color: #fff;
    }
    .kyc-card {
        border-radius: 12px;
        box-shadow: 0 4px 16px rgba(0,0,0,0.08);
        border: none;
        overflow: hidden;
    }
    .kyc-card-header {
        background: #f8f9fa;
        font-weight: 600;
        font-size: 18px;
        padding: 14px 20px;
        border-bottom: 1px solid #e9ecef;
    }
    .kyc-table {
        margin: 0;
        width: 100%;
        border-collapse: collapse;
    }
    .kyc-table th {
        font-weight: 600;
        font-size: 14px;
        color: #555;
        background: #f1f5f9;
        text-transform: uppercase;
        padding: 10px 12px;
        border-bottom: 1px solid #e5e7eb;
    }
    .kyc-table td {
        vertical-align: middle;
        font-size: 14px;
        color: #333;
        padding: 10px 12px;
        border-bottom: 1px solid #f0f0f0;
    }
    .kyc-table tr:hover {
        background: #f9fafb;
    }
    .kyc-badge-submission {
        background: #2575fc;
        color: #fff;
        font-size: 12px;
        padding: 4px 10px;
        border-radius: 20px;
        font-weight: 600;
    }
    .kyc-btn-details {
        padding: 6px 12px;
        font-size: 13px;
        border-radius: 6px;
        font-weight: 500;
        border: 1px solid #2575fc;
        background: #fff;
        color: #2575fc;
        transition: 0.3s;
        text-decoration: none;
    }
    .kyc-btn-details:hover {
        background: #2575fc;
        color: #fff;
    }
    .kyc-card nav {
    padding: 20px;
}

</style>

<div class="kyc-dashboard-wrapper">

    <!-- Header -->
    <div class="kyc-page-header">
        <h2>KYC Dashboard</h2>
        <a href="{{ route('admin.kyc_forms.create') }}" class="kyc-btn-generate">+ Generate KYC Link</a>
    </div>

    <!-- Card Widget -->
    <div class="kyc-card">
        <div class="kyc-card-header">
            Recent KYC Forms
        </div>
        <div class="table-responsive">
            <table class="kyc-table">
                <thead>
                    <tr>
                        <th style="width: 60px;">#</th>
                        <th>KYC Form Title</th>
                        <th>KYC Link</th>
                        <th style="width: 120px;">KYC Submissions</th>
                        <th style="width: 120px;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($forms as $index => $f)
                        <tr>
                            <td>{{ $index + 1 }}</td>
                            <td><strong>{{ $f->title }}</strong></td>
                            <td>
                                <a href="{{ route('kyc.show', $f->slug) }}" target="_blank" class="text-primary small">
                                    {{ route('kyc.show', $f->slug) }}
                                </a>
                            </td>
                            <td class="text-center">
                                <span class="kyc-badge-submission">{{ $f->submissions_count }}</span>
                            </td>
                            <td class="text-center">
                                <a href="{{ route('admin.kyc_forms.show', $f) }}" class="kyc-btn-details">
                                    View KYC
                                </a>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <div class="p-3">
            {{ $forms->links() }}
        </div>
    </div>
</div>
@endsection
