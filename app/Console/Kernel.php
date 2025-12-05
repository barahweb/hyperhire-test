<?php

namespace App\Console;

use Illuminate\Console\Scheduling\Schedule;
use Illuminate\Foundation\Console\Kernel as ConsoleKernel;

class Kernel extends ConsoleKernel
{
    protected $commands = [
        Commands\CheckPopularPeople::class,
    ];

    protected function schedule(Schedule $schedule)
    {
        $schedule->command('check:popular-people')->everyFourMinutes();
        
        // Log output for debugging
        $schedule->command('check:popular-people')
            ->sendOutputTo(storage_path('logs/popular-people.log'));
    }

    protected function commands()
    {
        $this->load(__DIR__.'/Commands');
        require base_path('routes/console.php');
    }
}