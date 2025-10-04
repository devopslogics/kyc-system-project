<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
class KycForm extends Model
{
use HasFactory;
protected $fillable = ['user_id', 'title', 'slug', 'fields'];
protected $casts = [ 'fields' => 'array' ];
public function submissions(): HasMany { return $this->hasMany(KycSubmission::class); }
}