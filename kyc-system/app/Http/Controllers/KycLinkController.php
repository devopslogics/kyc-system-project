<?php
namespace App\Http\Controllers;
use App\Models\KycForm;
class KycLinkController extends Controller
{
public function show(string $slug)
{
$form = KycForm::where('slug', $slug)->firstOrFail();
return view('public.kyc_capture', compact('form'));
}
}
