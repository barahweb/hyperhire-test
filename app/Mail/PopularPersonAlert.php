<?php 

namespace App\Mail;

use App\Models\PersonModel;
use Illuminate\Bus\Queueable;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class PopularPersonAlert extends Mailable
{
    use Queueable, SerializesModels;

    public $person;
    public $likeCount;

    /**
     * Create a new message instance.
     */
    public function __construct(PersonModel $person)
    {
        $this->person = $person;
        $this->likeCount = $person->like_count;
    }

    /**
     * Get the message envelope.
     */
    public function envelope(): Envelope
    {
        return new Envelope(
            subject: 'Popular Person Alert!',
        );
    }

    /**
     * Get the message content definition.
     */
    public function content(): Content
    {
        return new Content(
            markdown: 'emails.popular-person-alert',
            with: [
                'person' => $this->person,
                'likeCount' => $this->likeCount,
            ],
        );
    }

    /**
     * Get the attachments for the message.
     *
     * @return array<int, \Illuminate\Mail\Mailables\Attachment>
     */
    public function attachments(): array
    {
        return [];
    }
}