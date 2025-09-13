<?php

namespace Database\Seeders;

use App\Models\Product;
use App\Models\User;
use App\Models\Phone;
// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // User::factory(10)->create();

        User::factory()->create();
        $user = User::factory()
            ->has(Phone::factory()->count(5))
            ->count(10)->create();

        Product::factory(70)->create();

        // User::factory()->create([
        //     'name' => 'Test User',
        //     'email' => 'test@example.com',
        // ]);
    }
}
