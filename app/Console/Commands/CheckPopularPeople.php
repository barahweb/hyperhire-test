<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Mail;
use App\Mail\PopularPersonAlert;
use App\Models\PersonModel;

class CheckPopularPeople extends Command
{
    protected $signature = 'check:popular-people';
    protected $description = 'Check for people who got liked more than 50 times and notify admin';

    public function handle()
    {
        $popularPeople = PersonModel::where('like_count', '>=', 50)
                            ->get();

        foreach ($popularPeople as $person) {
            $this->sendAdminAlert($person);
            // update email sent
            $person->notified = true;
            $person->save();
        }

        $this->info("Found {$popularPeople->count()} new popular people.");
        
        return Command::SUCCESS;
    }

    protected function sendAdminAlert($person)
    {
        $adminEmail = config('app.admin_email', 'admin@example.com');
        
        Mail::to($adminEmail)->send(new PopularPersonAlert($person));
    }
}