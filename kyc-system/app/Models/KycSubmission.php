<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
class KycSubmission extends Model
{
use HasFactory;
protected $fillable = ['kyc_form_id', 'reference'];
public function form(): BelongsTo { return $this->belongsTo(KycForm::class,
'kyc_form_id'); }
public function images(): HasMany { return $this->hasMany(KycImage::class); }
}