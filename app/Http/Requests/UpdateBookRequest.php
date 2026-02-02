<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateBookRequest extends FormRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'title' => 'required|string|max:255',
            'author_id' => 'required|exists:authors,id',
            'isbn' => 'required|unique:books,isbn,' . $this->book->id,
            'published_date' => 'nullable|date',
            'price' => 'nullable|numeric|min:0',
            'description' => 'nullable|string',
        ];
    }
}