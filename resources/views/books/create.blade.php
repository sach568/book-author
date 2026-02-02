@extends('layouts.app')

@section('title', 'Create Book')

@section('content')
  <h1 class="mb-4">Create New Book</h1>

  <form action="{{ route('books.store') }}" method="POST">
    @csrf
    <div class="mb-3">
      <label for="title" class="form-label">Title *</label>
      <input type="text" class="form-control" id="title" name="title" required>
    </div>
    <div class="mb-3">
      <label for="author_id" class="form-label">Author *</label>
      <select class="form-control" id="author_id" name="author_id" required>
        <option value="">Select Author</option>
        @foreach($authors as $author)
          <option value="{{ $author->id }}">{{ $author->name }}</option>
        @endforeach
      </select>
    </div>
    <div class="mb-3">
      <label for="isbn" class="form-label">ISBN *</label>
      <input type="text" class="form-control" id="isbn" name="isbn" required>
    </div>
    <div class="mb-3">
      <label for="published_date" class="form-label">Published Date</label>
      <input type="date" class="form-control" id="published_date" name="published_date">
    </div>
    <div class="mb-3">
      <label for="price" class="form-label">Price</label>
      <input type="number" step="0.01" class="form-control" id="price" name="price">
    </div>
    <div class="mb-3">
      <label for="description" class="form-label">Description</label>
      <textarea class="form-control" id="description" name="description" rows="3"></textarea>
    </div>
    <button type="submit" class="btn btn-primary">Create Book</button>
    <a href="{{ route('books.index') }}" class="btn btn-secondary">Cancel</a>
  </form>
@endsection