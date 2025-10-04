<?php
namespace App\Http\Controllers;
use App\Http\Requests\StoreKycFormRequest;
use App\Models\KycForm;
use Illuminate\Support\Str;
class KycFormController extends Controller
{
public function index() {
$forms = KycForm::withCount('submissions')->latest()->paginate(20);
return view('admin.kyc_forms.index', compact('forms'));
}
public function create() { return view('admin.kyc_forms.create'); }
public function store(StoreKycFormRequest $request)
{
$form = KycForm::create([
'user_id' => auth()->id(),
'title' => $request->title,
'slug' => (string) Str::uuid(),
'fields' => $request->fields,
]);
return redirect()->route('admin.kyc_forms.show', $form)->with('status',
'KYC Link generated!');
}
public function show(KycForm $kyc_form)
{
return view('admin.kyc_forms.show', ['form' => $kyc_form]);
}
}
