<?php // app/Http/Requests/StoreKycFormRequest.php
namespace App\Http\Requests;
use Illuminate\Foundation\Http\FormRequest;
class StoreKycFormRequest extends FormRequest
{
public function authorize(): bool { return auth()->check() && auth()->user()->is_admin; }
public function rules(): array
{
return [
'title' => ['required','string','max:255'],
'fields' => ['required','array','min:1'],
'fields.*.label' => ['required','string','max:255'],
'fields.*.key' => ['required','string','max:100'],
'fields.*.required' => ['boolean'],
];

}
}
