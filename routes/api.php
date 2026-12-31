<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\UsuarioController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::get('/usuarios', [UsuarioController::class, 'index']);

Route::post('/usuarios', [UsuarioController::class, 'registrarUsuario']);

Route::get('/usuarios/{id}', [UsuarioController::class, 'mostrarUsuario']);

Route::put('/usuarios/{id}', [UsuarioController::class, 'editarUsuario']);

Route::delete('/usuarios/{id}', [UsuarioController::class, 'eliminarUsuario']);