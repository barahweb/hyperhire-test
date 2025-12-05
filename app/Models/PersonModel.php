<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class PersonModel extends Model
{
    use HasFactory;
    protected $table = 'persons';
    protected $primaryKey = 'id';
    protected $fillable = [
        'name',
        'user_id',
        'age',
        'image_path',
        'image_url',
        'location',
        'like_count',
        'dislike_count',
        'notified'
    ];

    public function likes(): HasMany
    {
        return $this->hasMany(LikeModel::class);
    }
}
