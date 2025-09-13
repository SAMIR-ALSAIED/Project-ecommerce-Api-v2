<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\CartController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\OrderController;
use App\Http\Resources\UserResource;

Route::get('/user', function (Request $request) {
    // return $request->user();
    return new UserResource(auth()->user()->load('phones'));
    // return new UserResource(auth()->user()->with('phones'));
    // return new UserResource($request->user());
})->middleware('auth:sanctum');


// products

Route::get('products', [ProductController::class, 'index']);
Route::post('products', [ProductController::class, 'store']);
Route::get('products/{id}', [ProductController::class, 'show']);
Route::delete('products/{id}', [ProductController::class, 'destroy']);
Route::put('products/{id}', [ProductController::class, 'update']);


route::middleware('auth:sanctum')->group(function(){

    
// cart
Route::get('cart/get',[CartController::class,'index']); 
Route::post('cart/add',[CartController::class,'add']);
Route::put('cart/update',[CartController::class,'update']); 
Route::delete('cart/remove/{id}', [CartController::class, 'remove']);

});




// Auth 

Route::post('register', [AuthController::class, 'Register']);
Route::post('login', [AuthController::class, 'login']);

