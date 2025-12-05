<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LikeModel extends Model
{
    protected $primaryKey = 'id';
    protected $table = 'likes';
    protected $fillable = [
        'user_id',
        'person_id',
        'type',
    ];

    public function person()
    {
        return $this->belongsTo(PersonModel::class, 'person_id');
    }
}
