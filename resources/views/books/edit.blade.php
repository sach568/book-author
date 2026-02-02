@extends('layouts.app')

@section('title', 'Edit Book')

@section('content')
  <h1 class="mb-4">Edit Book: {{ $book->title }}</h1>

  <form action="{{ route('books.update', $book) }}" method="POST">
    @csrf
    @method('PUT')
    <div class="mb-3">
      <label for="title" class="form-label">Title *</label>
      <input type="text" class="form-control" id="title" name="title" value="{{ old('title', $book->title) }}" required>
    </div>
    <div class="mb-3">
      <label for="author_id" class="form-label">Author *</label>
      <select class="form-control" id="author_id" name="author_id" required>
        <option value="">Select Author</option>
        @foreach($authors as $author)
          <option value="{{ $author->id }}" {{ $book->author_id == $author->id ? 'selected' : '' }}>
            {{ $author->name }}
          </option>
        @endforeach
      </select>
    </div>
    <div class="mb-3">
      <label for="isbn" class="form-label">ISBN *</label>
      <input type="text" class="form-control" id="isbn" name="isbn" value="{{ old('isbn', $book->isbn) }}" required>
    </div>
    <div class="mb-3">
      <label for="published_date" class="form-label">Published Date</label>
      <input type="date" class="form-control" id="published_date" name="published_date"
        value="{{ old('published_date', $book->published_date ? $book->published_date->format('Y-m-d') : '') }}">
    </div>
    <div class="mb-3">
      <label for="price" class="form-label">Price</label>
      <input type="number" step="0.01" class="form-control" id="price" name="price"
        value="{{ old('price', $book->price) }}">
    </div>
    <div class="mb-3">
      <label for="description" class="form-label">Description</label>
      <textarea class="form-control" id="description" name="description"
        rows="3">{{ old('description', $book->description) }}</textarea>
    </div>
    <button type="submit" class="btn btn-primary">Update Book</button>
    <a href="{{ route('books.index') }}" class="btn btn-secondary">Cancel</a>
  </form>
@endsection