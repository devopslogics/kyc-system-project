<?php

use App\Http\Controllers\ProfileController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\{AdminController, KycFormController, KycLinkController,
KycSubmissionController};

Route::get('/', function () {
    return view('welcome');
});

Route::middleware(['auth'])->group(function () {
    Route::get('/dashboard', [AdminController::class, 'dashboard'])->name('dashboard');
});

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});
require __DIR__.'/auth.php';


// Auth scaffolding: breeze/ui/etc. Ensure login routes exist
Route::middleware(['auth'])->prefix('admin')->name('admin.')->group(function () {

// Generate KYC Link flow
Route::get('/kyc-forms', [KycFormController::class, 'index'])->name('kyc_forms.index');
Route::get('/kyc-forms/create', [KycFormController::class, 'create'])->name('kyc_forms.create');
Route::post('/kyc-forms', [KycFormController::class, 'store'])->name('kyc_forms.store');
Route::get('/kyc-forms/{kyc_form}', [KycFormController::class, 'show'])->name('kyc_forms.show');
});
// Public KYC link
Route::get('/kyc/{slug}', [KycLinkController::class, 'show'])->name('kyc.show');
Route::post('/kyc/{slug}', [KycSubmissionController::class, 'store'])->name('kyc.submit');
Route::get('/kyc/{slug}/thanks', [KycSubmissionController::class, 'thanks'])->name('kyc.thanks');


