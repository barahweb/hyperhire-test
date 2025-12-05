<?php

use Illuminate\Support\Facades\Route;

use App\Mail\PopularPersonAlert;
use App\Models\PersonModel;
use Illuminate\Support\Facades\Mail;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/test-email', function () {
    $person = PersonModel::first();
    
    if (!$person) {
        return 'No person found';
    }
    
    try {
        Mail::to('bagoesanugrah69@gmail.com')->send(new PopularPersonAlert($person));
        return 'Email sent successfully!';
    } catch (\Exception $e) {
        return 'Error: ' . $e->getMessage();
    }
});
