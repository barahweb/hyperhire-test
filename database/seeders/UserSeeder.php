<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\PersonModel;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    public function run(): void
    {

    // Disable foreign key checks
    DB::statement('SET FOREIGN_KEY_CHECKS=0');
    
    // Clear tables in correct order (child tables first)
    DB::table('likes')->truncate();
    DB::table('persons')->truncate();
    DB::table('users')->truncate();
    
    // Re-enable foreign key checks
    DB::statement('SET FOREIGN_KEY_CHECKS=1');
    
    

        // Create users with their person profiles
        $userData = [
            [
                'user' => [
                    'name' => 'John Doe',
                    'email' => 'john@example.com',
                    'password' => Hash::make('password'),
                ],
                'person' => [
                    'name' => 'John Doe',
                    'age' => 28,
                    'image_url' => 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop',
                    'location' => 'New York, USA',
                    'like_count' => 45,
                    'dislike_count' => 3,
                ]
            ],
            [
                'user' => [
                    'name' => 'Jane Smith',
                    'email' => 'jane@example.com',
                    'password' => Hash::make('password'),
                ],
                'person' => [
                    'name' => 'Jane Smith',
                    'age' => 25,
                    'image_url' => 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=400&h=400&fit=crop',
                    'location' => 'Los Angeles, USA',
                    'like_count' => 67,
                    'dislike_count' => 2,
                ]
            ],
            [
                'user' => [
                    'name' => 'Alex Johnson',
                    'email' => 'alex@example.com',
                    'password' => Hash::make('password'),
                ],
                'person' => [
                    'name' => 'Alex Johnson',
                    'age' => 32,
                    'image_url' => 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&h=400&fit=crop',
                    'location' => 'San Francisco, USA',
                    'like_count' => 89,
                    'dislike_count' => 5,
                ]
            ],
            [
                'user' => [
                    'name' => 'Emily Wilson',
                    'email' => 'emily@example.com',
                    'password' => Hash::make('password'),
                ],
                'person' => [
                    'name' => 'Emily Wilson',
                    'age' => 29,
                    'image_url' => 'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400&h=400&fit=crop',
                    'location' => 'Chicago, USA',
                    'like_count' => 52,
                    'dislike_count' => 4,
                ]
            ],
            [
                'user' => [
                    'name' => 'Michael Brown',
                    'email' => 'michael@example.com',
                    'password' => Hash::make('password'),
                ],
                'person' => [
                    'name' => 'Michael Brown',
                    'age' => 35,
                    'image_url' => 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=400&fit=crop',
                    'location' => 'Miami, USA',
                    'like_count' => 31,
                    'dislike_count' => 7,
                ]
            ],
        ];

        foreach ($userData as $data) {
            // Create user
            $user = User::create($data['user']);
            
            // Create person profile for this user
            $personData = $data['person'];
            $personData['user_id'] = $user->id;
            PersonModel::create($personData);
        }

        // Create additional users with factory (if needed)
        if (class_exists(\Database\Factories\UserFactory::class)) {
            User::factory()->count(15)->create()->each(function ($user) {
                PersonModel::create([
                    'user_id' => $user->id,
                    'name' => $user->name,
                    'age' => rand(18, 65),
                    'image_url' => 'https://picsum.photos/400/400?random=' . $user->id,
                    'location' => $this->getRandomLocation(),
                    'like_count' => rand(0, 100),
                    'dislike_count' => rand(0, 20),
                ]);
            });
        }

        $this->command->info('Successfully seeded ' . User::count() . ' users with their person profiles!');
    }

    private function getRandomLocation(): string
    {
        $locations = [
            'New York, USA', 'Los Angeles, USA', 'Chicago, USA', 'Houston, USA',
            'London, UK', 'Tokyo, Japan', 'Paris, France', 'Sydney, Australia',
            'Toronto, Canada', 'Berlin, Germany', 'Singapore', 'Hong Kong',
        ];
        return $locations[array_rand($locations)];
    }

    private function getRandomInterests(): array
    {
        $allInterests = [
            'coding', 'hiking', 'photography', 'travel', 'music', 'reading',
            'cooking', 'gaming', 'fitness', 'yoga', 'art', 'dancing',
            'movies', 'sports', 'writing', 'gardening', 'painting', 'cycling',
        ];
        
        $count = rand(2, 5);
        $interests = [];
        
        for ($i = 0; $i < $count; $i++) {
            $interest = $allInterests[array_rand($allInterests)];
            if (!in_array($interest, $interests)) {
                $interests[] = $interest;
            }
        }
        
        return $interests;
    }
}