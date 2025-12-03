<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel - @yield('title', 'Dashboard')</title>
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Murecho:wght@100..900&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Murecho', sans-serif; background: #f5f7fa; margin: 0; }
        .admin-header { background: #2c3e50; color: #fff; padding: 20px 40px; display: flex; justify-content: space-between; align-items: center; }
        .admin-sidebar { width: 220px; background: #fff; min-height: 100vh; box-shadow: 2px 0 8px rgba(0,0,0,0.04); position: fixed; top: 0; left: 0; padding-top: 80px; }
        .admin-sidebar ul { list-style: none; padding: 0; margin: 0; }
        .admin-sidebar ul li { margin: 0; }
        .admin-sidebar ul li a { display: block; padding: 15px 30px; color: #2c3e50; text-decoration: none; transition: background 0.2s; }
        .admin-sidebar ul li a.active, .admin-sidebar ul li a:hover { background: #3498db; color: #fff; }
        .admin-content { margin-left: 220px; padding: 40px 30px; }
    </style>
    @stack('styles')
</head>
<body>
    <div class="admin-header">
        <h2>Admin Panel</h2>
        <div>
            <a href="{{ route('admin.dashboard') }}" class="btn btn-light"><i class="fas fa-home"></i> Dashboard</a>
            <a href="{{ route('logout') }}" class="btn btn-danger"
               onclick="event.preventDefault();document.getElementById('logout-form').submit();">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
            <form id="logout-form" action="{{ route('logout') }}" method="POST" style="display:none;">
                @csrf
            </form>
        </div>
    </div>
    <div class="admin-sidebar">
        <ul>
            <li><a href="{{ route('admin.dashboard') }}" class="{{ request()->routeIs('admin.dashboard') ? 'active' : '' }}"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
            <li><a href="{{ route('admin.users.index') }}" class="{{ request()->routeIs('admin.users.*') ? 'active' : '' }}"><i class="fas fa-users"></i> Users</a></li>
            <!-- Add more admin links here -->
        </ul>
    </div>
    <div class="admin-content">
        @yield('content')
    </div>
    @stack('scripts')
</body>
</html>