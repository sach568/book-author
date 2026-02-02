@extends('layouts.app')

@section('title', $author->name)

@section('content')
  <div class="card">
    <div class="card-header d-flex justify-content-between align-items-center">
      <h4>Author Details</h4>
      <div>
        <a href="{{ route('authors.edit', $author) }}" class="btn btn-warning">Edit</a>
        <form action="{{ route('authors.destroy', $author) }}" method="POST" class="d-inline">
          @csrf
          @method('DELETE')
          <button type="submit" class="btn btn-danger" onclick="return confirm('Are you sure?')">Delete</button>
        </form>
      </div>
    </div>
    <div class="card-body">
      <h5>{{ $author->name }}</h5>
      <p><strong>Email:</strong> {{ $author->email }}</p>
      <p><strong>Birth Date:</strong> {{ $author->birth_date ? $author->birth_date->format('M d, Y') : 'N/A' }}</p>
      <p><strong>Biography:</strong> {{ $author->biography ?? 'N/A' }}</p>

      <hr>
      <h5>Books by this author:</h5>
      @if($author->books->count() > 0)
        <table class="table table-sm">
          <thead>
            <tr>
              <th>Title</th>
              <th>ISBN</th>
              <th>Published Date</th>
              <th>Price</th>
            </tr>
          </thead>
          <tbody>
            @foreach($author->books as $book)
              <tr>
                <td><a href="{{ route('books.show', $book) }}">{{ $book->title }}</a></td>
                <td>{{ $book->isbn }}</td>
                <td>{{ $book->published_date ? $book->published_date->format('M d, Y') : 'N/A' }}</td>
                <td>${{ number_format($book->price, 2) }}</td>
              </tr>
            @endforeach
          </tbody>
        </table>
      @else
        <p class="text-muted">No books found for this author.</p>
      @endif
    </div>
  </div>
  <a href="{{ route('authors.index') }}" class="btn btn-secondary mt-3">Back to Authors</a>
@endsection