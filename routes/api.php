<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

// Rutas de ejemplo para contacto
Route::post('/contact', function () {
    // Aquí iría la lógica para guardar el contacto
    return response()->json([
        'success' => true,
        'message' => 'Mensaje enviado correctamente'
    ]);
});

// Rutas para obtener información
Route::get('/services', function () {
    return response()->json([
        'data' => []
    ]);
});

Route::get('/company', function () {
    return response()->json([
        'name' => 'Antares Resources SAC',
        'description' => 'Ingenieros Consultores'
    ]);
});
