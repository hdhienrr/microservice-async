<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;

class RabbitMQPublisher
{
    private string $host;
    private string $port;
    private string $user;
    private string $password;
    private string $vhost;

    public function __construct()
    {
        $this->host = config('services.rabbitmq.host', 'host.docker.internal');
        $this->port = config('services.rabbitmq.port', '15672');
        $this->user = config('services.rabbitmq.user', 'guest');
        $this->password = config('services.rabbitmq.password', 'guest');
        $this->vhost = config('services.rabbitmq.vhost', '%2F'); // URL-encoded "/"
    }

    /**
     * Publish message to RabbitMQ queue via HTTP API
     */
    public function publish(string $queue, array $message): bool
    {
        $url = "http://{$this->host}:{$this->port}/api/exchanges/{$this->vhost}/amq.default/publish";

        $payload = [
            'properties' => [
                'delivery_mode' => 2, // persistent message
            ],
            'routing_key' => $queue,
            'payload' => json_encode($message),
            'payload_encoding' => 'string',
        ];

        try {
            $response = Http::withBasicAuth($this->user, $this->password)
                ->timeout(10)
                ->post($url, $payload);

            if ($response->successful()) {
                $result = $response->json();
                return $result['routed'] ?? false;
            }

            \Log::error('RabbitMQ publish failed', [
                'status' => $response->status(),
                'body' => $response->body(),
            ]);

            return false;
        } catch (\Exception $e) {
            \Log::error('RabbitMQ publish exception', [
                'message' => $e->getMessage(),
            ]);

            return false;
        }
    }
}
