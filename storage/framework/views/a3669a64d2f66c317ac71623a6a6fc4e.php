<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer List Report</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            color: #333;
            background-color: #fff;
            margin: 20px;
            font-size: 12px;
            line-height: 1.4;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #333;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .title {
            font-size: 20px;
            font-weight: bold;
            margin: 0;
        }
        .meta-info {
            text-align: right;
            font-size: 10px;
            color: #666;
        }
        .report-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .report-table th, .report-table td {
            border: 1px solid #ddd;
            padding: 8px 10px;
            text-align: left;
        }
        .report-table th {
            background-color: #f5f5f5;
            font-weight: bold;
        }
        .report-table tr:nth-child(even) {
            background-color: #fafafa;
        }
        .status-badge {
            display: inline-block;
            padding: 3px 6px;
            font-size: 9px;
            font-weight: bold;
            border-radius: 3px;
            text-transform: uppercase;
        }
        .status-green {
            background-color: #d1fae5;
            color: #065f46;
            border: 1px solid #a7f3d0;
        }
        .status-blue {
            background-color: #dbeafe;
            color: #1e40af;
            border: 1px solid #bfdbfe;
        }
        .status-red {
            background-color: #fee2e2;
            color: #991b1b;
            border: 1px solid #fca5a5;
        }
        @media print {
            body {
                margin: 0;
                font-size: 10px;
            }
            .header {
                margin-bottom: 10px;
            }
            .report-table th, .report-table td {
                padding: 6px 8px;
            }
            .no-print {
                display: none !important;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <div>
            <h1 class="title">NSM Marketing - Customer List Report</h1>
            <p style="margin: 4px 0 0 0; color: #555;">Submissions list of active client strategies</p>
        </div>
        <div class="meta-info">
            <div><strong>Generated At:</strong> <?php echo e($generatedAt); ?></div>
            <div><strong>Operator:</strong> <?php echo e($user); ?></div>
            <div><strong>Total Customers:</strong> <?php echo e(count($reports)); ?></div>
        </div>
    </div>

    <table class="report-table">
        <thead>
            <tr>
                <th style="width: 50px;">Date</th>
                <th style="width: 110px;">Customer Name</th>
                <th style="width: 80px;">Phone Number</th>
                <th style="width: 90px;">Store / Org</th>
                <th style="width: 80px;">Project Type</th>
                <th>Full Address (Ward, Area, Thana, District)</th>
                <th style="width: 60px; text-align: center;">Status</th>
            </tr>
        </thead>
        <tbody>
            <?php $__empty_1 = true; $__currentLoopData = $reports; $__env->addLoop($__currentLoopData); foreach($__currentLoopData as $report): $__env->incrementLoopIndices(); $loop = $__env->getLastLoop(); $__empty_1 = false; ?>
                <tr>
                    <td><?php echo e(substr($report->report_date, 0, 10)); ?></td>
                    <td>
                        <strong><?php echo e($report->customer_name); ?></strong>
                        <?php if($report->customerDesignation): ?>
                            <br><span style="font-size: 9px; color: #666;">(<?php echo e($report->customerDesignation->name); ?>)</span>
                        <?php endif; ?>
                    </td>
                    <td><?php echo e($report->phone_number); ?></td>
                    <td><?php echo e($report->store_or_organization_name); ?></td>
                    <td><?php echo e($report->category?->name ?? 'N/A'); ?></td>
                    <td>
                        <?php if($report->ward_no): ?> Ward <?php echo e($report->ward_no); ?>, <?php endif; ?>
                        <?php echo e($report->address); ?>,
                        <?php echo e($report->area?->name ?? 'N/A'); ?>,
                        <?php echo e($report->area?->thana?->name ?? 'N/A'); ?>,
                        <?php echo e($report->area?->thana?->district?->name ?? 'N/A'); ?>

                    </td>
                    <td style="text-align: center;">
                        <span class="status-badge status-<?php echo e($report->signal); ?>">
                            <?php echo e($report->signal); ?>

                        </span>
                    </td>
                </tr>
            <?php endforeach; $__env->popLoop(); $loop = $__env->getLastLoop(); if ($__empty_1): ?>
                <tr>
                    <td colspan="7" style="text-align: center; padding: 20px; color: #666;">No customer records found matching the active filters.</td>
                </tr>
            <?php endif; ?>
        </tbody>
    </table>

    <script>
        window.onload = function() {
            window.print();
            // Automatically close the window/tab after the print dialog closes
            window.onafterprint = function() {
                window.close();
            };
        };
    </script>
</body>
</html>
<?php /**PATH E:\laragon\www\nsmmarketing\resources\views/print-reports.blade.php ENDPATH**/ ?>