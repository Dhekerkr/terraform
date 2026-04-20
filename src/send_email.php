<?php
require __DIR__ . '/vendor/autoload.php';

use Aws\Ses\SesClient;

function sendArticleEmail(string $title, string $author): void
{
    $client = new SesClient([
        'version' => 'latest',
        'region'  => getenv('AWS_REGION') ?: 'eu-west-1'
    ]);

    $sender = getenv('SES_SENDER_EMAIL');
    $recipient = getenv('SES_RECIPIENT_EMAIL');

    if (!$sender || !$recipient) {
        return;
    }

    $client->sendEmail([
        'Source' => $sender,
        'Destination' => [
            'ToAddresses' => [$recipient]
        ],
        'Message' => [
            'Subject' => [
                'Data' => 'Nouvel article ajouté'
            ],
            'Body' => [
                'Text' => [
                    'Data' => "Titre : $title`nAuteur : $author"
                ]
            ]
        ]
    ]);
}
