<?php

use App\Http\Controllers\AdminController;
use Illuminate\Support\Facades\Route;

Route::middleware(['auth', 'admin'])->group(function () {
    Route::get('/admin/dashboard', [AdminController::class, 'dashboard'])->name('admin.dashboard');
    
    // Users management
    Route::get('/admin/users', [AdminController::class, 'users'])->name('admin.users');
    Route::get('/admin/users/create', [AdminController::class, 'createUser'])->name('admin.users.create');
    Route::post('/admin/users', [AdminController::class, 'storeUser'])->name('admin.users.store');
    Route::get('/admin/users/{user}/edit', [AdminController::class, 'editUser'])->name('admin.users.edit');
    Route::put('/admin/users/{user}', [AdminController::class, 'updateUser'])->name('admin.users.update');
    Route::delete('/admin/users/{user}', [AdminController::class, 'deleteUser'])->name('admin.users.delete');
    
    // Hospitals management
    Route::get('/admin/hospitals', [AdminController::class, 'hospitals'])->name('admin.hospitals');
    Route::get('/admin/hospitals/create', [AdminController::class, 'createHospital'])->name('admin.hospitals.create');
    Route::post('/admin/hospitals', [AdminController::class, 'storeHospital'])->name('admin.hospitals.store');
    Route::get('/admin/hospitals/{hospital}/edit', [AdminController::class, 'editHospital'])->name('admin.hospitals.edit');
    Route::put('/admin/hospitals/{hospital}', [AdminController::class, 'updateHospital'])->name('admin.hospitals.update');
    Route::delete('/admin/hospitals/{hospital}', [AdminController::class, 'deleteHospital'])->name('admin.hospitals.delete');
});
