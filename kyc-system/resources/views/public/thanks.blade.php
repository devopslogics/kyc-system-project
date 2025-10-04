@extends('layouts.app')

@section('content')
<div class="kyc-thankyou-container">
    <div class="kyc-thankyou-card">
        <div class="kyc-thankyou-icon">✅</div>
        <h2>Thank You!</h2>
        <p>Your KYC images have been submitted successfully.</p>
    </div>
</div>

<style>
.kyc-thankyou-container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 70vh;
    background: #f9fafb;
    padding: 20px;
}

.kyc-thankyou-card {
    background: #fff;
    border-radius: 12px;
    padding: 40px 30px;
    text-align: center;
    max-width: 450px;
    width: 100%;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    border: 1px solid #e5e7eb;
}

.kyc-thankyou-icon {
    font-size: 48px;
    margin-bottom: 15px;
}

.kyc-thankyou-card h2 {
    font-size: 24px;
    font-weight: 600;
    color: #111827;
    margin-bottom: 10px;
}

.kyc-thankyou-card p {
    font-size: 16px;
    color: #4b5563;
    margin-bottom: 20px;
}

.kyc-btn {
    display: inline-block;
    background: #2563eb;
    color: #fff;
    padding: 10px 20px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 14px;
    font-weight: 500;
    transition: background 0.2s ease;
}

.kyc-btn:hover {
    background: #1d4ed8;
}
</style>
@endsection
