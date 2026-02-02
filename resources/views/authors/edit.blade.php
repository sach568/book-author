@extends('layouts.app')

@section('title', 'Edit Author')

@section('content')
  <h1 class="mb-4">Edit Author: {{ $author->name }}</h1>

  <form action="{{ route('authors.update', $author) }}" method="POST">
    @csrf
    @method('PUT')
    <div class="mb-3">
      <label for="name" class="form-label">Name *</label>
      <input type="text" class="form-control" id="name" name="name" value="{{ old('name', $author->name) }}" required>
    </div>
    <div class="mb-3">
      <label for="email" class="form-label">Email *</label>
      <input type="email" class="form-control" id="email" name="email" value="{{ old('email', $author->email) }}"
        required>
    </div>
    <div class="mb-3">
      <label for="birth_date" class="form-label">Birth Date</label>
      <input type="date" class="form-control" id="birth_date" name="birth_date"
        value="{{ old('birth_date', $author->birth_date ? $author->birth_date->format('Y-m-d') : '') }}">
    </div>
    <div class="mb-3">
      <label for="biography" class="form-label">Biography</label>
      <textarea class="form-control" id="biography" name="biography"
        rows="3">{{ old('biography', $author->biography) }}</textarea>
    </div>
    <button type="submit" class="btn btn-primary">Update Author</button>
    <a href="{{ route('authors.index') }}" class="btn btn-secondary">Cancel</a>
  </form>
@endsection