@extends('layouts.app')

@section('content')
<div class="container-fluid px-4">
    <h1 class="mt-4 mb-4"><i class="fas fa-calendar-check"></i> Appointments Management</h1>
    <div class="d-flex justify-content-end mb-3">
        <a href="{{ route('appointments.create') }}" class="btn btn-primary">
            <i class="fas fa-plus"></i> Create Appointment
        </a>
    </div>

    @if(session('success'))
        <div class="alert alert-success">
            {{ session('success') }}
        </div>
    @endif

    <div class="card shadow-sm mb-4">
        <div class="card-header bg-white border-bottom">
            <i class="fas fa-table me-1"></i>
            <span class="fw-bold">Appointments List</span>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle" id="appointmentsTable">
                    <thead class="table-light">
                        <tr>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Patient</th>
                            <th>Doctor</th>
                            <th>Type</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($appointments as $appointment)
                        <tr>
                            <td>{{ \Carbon\Carbon::parse($appointment->date)->format('M d, Y') }}</td>
                            <td>{{ \Carbon\Carbon::parse($appointment->time)->format('h:i A') }}</td>
                            <td>{{ $appointment->patient_first_name }} {{ $appointment->patient_last_name }}</td>
                            <td>Dr. {{ $appointment->doctor_first_name }} {{ $appointment->doctor_last_name }}</td>
                            <td>
                                @if(property_exists($appointment, 'type') && $appointment->type == 'video')
                                    <span class="badge bg-info">Video Call</span>
                                @elseif(property_exists($appointment, 'type'))
                                    <span class="badge bg-primary">In-Person</span>
                                @else
                                    <span class="badge bg-secondary">N/A</span>
                                @endif
                            </td>
                            <td>
                                <span class="badge bg-{{ 
                                    $appointment->status === 'completed' ? 'success' : 
                                    ($appointment->status === 'cancelled' ? 'danger' : 
                                    ($appointment->status === 'confirmed' ? 'primary' : 'warning'))
                                }}">
                                    {{ ucfirst($appointment->status) }}
                                </span>
                            </td>
                            <td>
                                <div class="btn-group" role="group">
                                    <a href="{{ route('admin.appointments.show', $appointment->id) }}" 
                                       class="btn btn-sm btn-outline-info me-2">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="{{ route('admin.appointments.edit', $appointment->id) }}" 
                                       class="btn btn-sm btn-outline-warning me-2">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    @if($appointment->status !== 'completed')
                                        <form action="{{ route('admin.appointments.delete', $appointment->id) }}" 
                                              method="POST" class="d-inline">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="btn btn-sm btn-outline-danger" 
                                                    onclick="return confirm('Are you sure you want to delete this appointment?')">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </form>
                                    @endif
                                </div>
                            </td>
                        </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="d-flex justify-content-center mt-3">
                {{ $appointments->links() }}
            </div>
        </div>
    </div>
</div>

@push('styles')
<style>
    .btn-group {
        display: flex;
        gap: 5px;
    }
    .table td {
        vertical-align: middle;
    }
    .badge {
        font-size: 0.85em;
        padding: 0.4em 0.8em;
    }
    .card-header {
        font-size: 1.1em;
        font-weight: 600;
        background: #f8f9fa;
    }
</style>
@endpush

@push('scripts')
<script>
    $(document).ready(function() {
        $('#appointmentsTable').DataTable({
            "order": [[0, "desc"], [1, "desc"]],
            "pageLength": 10,
        });
    });
</script>
@endpush
@endsection
