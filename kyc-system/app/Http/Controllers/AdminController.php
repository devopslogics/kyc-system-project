<?php // app/Http/Controllers/AdminController.php
namespace App\Http\Controllers;
use App\Models\KycForm;
class AdminController extends Controller
{
public function dashboard()
{
    
$forms = KycForm::withCount('submissions')->latest()->paginate(10);
return view('admin.dashboard', compact('forms'));
}
}
