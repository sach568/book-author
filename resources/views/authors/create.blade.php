@extends('layouts.app')

@section('title', 'Create Author')

@section('content')
  <h1 class="mb-4">Create New Author</h1>

  <form action="{{ route('authors.store') }}" method="POST">
    @csrf
    <div class="mb-3">
      <label for="name" class="form-label">Name *</label>
      <input type="text" class="form-control" id="name" name="name" required>
    </div>
    <div class="mb-3">
      <label for="email" class="form-label">Email *</label>
      <input type="email" class="form-control" id="email" name="email" required>
    </div>
    <div class="mb-3">
      <label for="birth_date" class="form-label">Birth Date</label>
      <input type="date" class="form-control" id="birth_date" name="birth_date">
    </div>
    <div class="mb-3">
      <label for="biography" class="form-label">Biography</label>
      <textarea class="form-control" id="biography" name="biography" rows="3"></textarea>
    </div>
    <button type="submit" class="btn btn-primary">Create Author</button>
    <a href="{{ route('authors.index') }}" class="btn btn-secondary">Cancel</a>
  </form>
@endsection