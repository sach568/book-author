<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Author;
use App\Models\Book;

class DatabaseSeeder extends Seeder
{
    public function run()
    {
        // Create 10 authors
        $authors = Author::factory(10)->create();

        // For each author, create 2-5 books
        $authors->each(function ($author) {
            Book::factory(rand(2, 5))->create([
                'author_id' => $author->id,
            ]);
        });
    }
}