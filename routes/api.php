<?php

use App\Http\Controllers\MataPelajaranController;
use App\Http\Controllers\PersonController;
use App\Http\Controllers\PesertaController;
use App\Http\Controllers\SiswaController;
use App\Http\Controllers\UjianController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

// Route::get('/siswa', function() {
//     // return 'Hallo';
//     return response()->json([
//         'test' => 'yey'
//     ]);
// });

Route::prefix('persons')->group(function () {
    Route::get('/', [PersonController::class, 'index']);
    Route::patch('/like/{id}', [PersonController::class, 'like']);
    Route::patch('/dislike/{id}', [PersonController::class, 'dislike']);
    Route::get('/likedPeople', [PersonController::class, 'likedPeople']);
});