<?php
namespace App\Http\Controllers;
use App\Models\KycForm;
use App\Models\KycImage;
use App\Models\KycSubmission;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
class KycSubmissionController extends Controller
{
public function store(Request $request, string $slug)
{
$form = KycForm::where('slug', $slug)->firstOrFail();
// Expecting files: images[field_key]
$rules = [];
foreach ($form->fields as $f) {
$key = $f['key'];
$req = $f['required'] ?? false ? 'required' : 'nullable';
$rules["images.$key"] = [$req, 'image', 'mimes:jpeg,png,jpg', 'max:
5120'];
}
$rules['reference'] = ['nullable','string','max:255'];
$validated = $request->validate($rules);
$submission = KycSubmission::create([
'kyc_form_id' => $form->id,
'reference' => $request->input('reference'),
]);
foreach ($form->fields as $f) {
$key = $f['key'];
if ($request->hasFile("images.$key")) {
$file = $request->file("images.$key");
$path = $file->store("kyc_images/{$form->id}/{$submission->id}",
'public');
KycImage::create([
'kyc_submission_id' => $submission->id,
'field_key' => $key,
'path' => $path,
]);
}
}
return redirect()->route('kyc.thanks', $form->slug);
}
public function thanks(string $slug)
{
return view('public.thanks');
}
}