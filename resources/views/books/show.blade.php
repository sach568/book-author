@extends('layouts.app')

@section('title', $book->title)

@section('content')
  <div class="card">
    <div class="card-header d-flex justify-content-between align-items-center">
      <h4>Book Details</h4>
      <div>
        <a href="{{ route('books.edit', $book) }}" class="btn btn-warning">Edit</a>
        <form action="{{ route('books.destroy', $book) }}" method="POST" class="d-inline">
          @csrf
          @method('DELETE')
          <button type="submit" class="btn btn-danger" onclick="return confirm('Are you sure?')">Delete</button>
        </form>
      </div>
    </div>
    <div class="card-body">
      <h5>{{ $book->title }}</h5>
      <p><strong>Author:</strong> <a href="{{ route('authors.show', $book->author) }}">{{ $book->author->name }}</a></p>
      <p><strong>ISBN:</strong> {{ $book->isbn }}</p>
      <p><strong>Published Date:</strong> {{ $book->published_date ? $book->published_date->format('M d, Y') : 'N/A' }}
      </p>
      <p><strong>Price:</strong> ${{ number_format($book->price, 2) }}</p>
      <p><strong>Description:</strong> {{ $book->description ?? 'N/A' }}</p>
    </div>
  </div>
  <a href="{{ route('books.index') }}" class="btn btn-secondary mt-3">Back to Books</a>
@endsection