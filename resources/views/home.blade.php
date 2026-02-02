@extends('layouts.app')

@section('title', 'Home')

@section('content')
  <div class="text-center">
    <h1 class="display-4">Book & Author Management System</h1>
    <p class="lead">A simple Laravel backend to manage Authors and their Books</p>

    <div class="row mt-5">
      <div class="col-md-6">
        <div class="card">
          <div class="card-body">
            <h5 class="card-title">Authors</h5>
            <p class="card-text">Manage authors, their details and biographies</p>
            <a href="{{ route('authors.index') }}" class="btn btn-primary">Manage Authors</a>
          </div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card">
          <div class="card-body">
            <h5 class="card-title">Books</h5>
            <p class="card-text">Manage books, their details and relationships</p>
            <a href="{{ route('books.index') }}" class="btn btn-primary">Manage Books</a>
          </div>
        </div>
      </div>
    </div>
  </div>
@endsection