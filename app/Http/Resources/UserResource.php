<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class UserResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        // return parent::toArray($request);

          return [
            'UserId' => $this->id,
            'name' => $this->name,
            'email' => $this->email,
            'phones'=> PhoneResource::collection($this->whenLoaded('phones')),
            'CreatedAt' => $this->created_at->diffForHumans(),
            // 'updated_at' => $this->updated_at,
        ];


    }
}
