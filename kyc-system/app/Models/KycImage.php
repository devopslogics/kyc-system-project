<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
class KycImage extends Model
{
use HasFactory;
protected $fillable = ['kyc_submission_id', 'field_key', 'path'];
public function submission(): BelongsTo { return $this->belongsTo(KycSubmission::class); }
}
