<?php

namespace Modules\Attributes\Entities;

use Illuminate\Database\Eloquent\Model;

class Status extends Model
{
    protected $fillable = ['name'];
    protected $table = 'statuses';
    
    public $timestamps = true;
}
