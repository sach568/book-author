<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateAuthorRequest extends FormRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:authors,email,' . $this->author->id,
            'birth_date' => 'nullable|date',
            'biography' => 'nullable|string',
        ];
    }
}