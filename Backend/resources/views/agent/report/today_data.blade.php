@extends('agent.layouts.agent_template')

@section('content')
<div class="card shadow mb-4">
    <div class="card-header py-3">
        <h6 class="m-0 font-weight-bold text-primary mb-4">
            今日概况
        </h6>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>Tổng số thành viên cấp dưới</th>
                        <th>Tổng số đại lý cấp dưới</th>
                        <th>Số lượng thành viên trực tiếp</th>
                        <th>Số lượng đại lý trực tiếp</th>
                        <th>Số lượng thành viên mới hôm nay</th>
                        <th>Tổng số tiền gửi hôm nay</th>
                        <th>Tổng số tiền rút hôm nay</th>
                        <th>Cược hôm nay</th>
                        <th>Cược hợp lệ ngay hôm nay</th>
                        <th>Thắng hay thua hôm nay</th>
                    </tr>
                </thead>

                <tbody>
                    <tr>
                        <td>{{$child_member_count}}</td>
                        <td>{{$child_agent_count}}</td>
                        <td>{{$directly_member_count}}</td>
                        <td>{{$directly_agent_count}}</td>
                        <td>{{$add_member_count}}</td>
                        <td>{{$all_recharge}}</td>
                        <td>{{$all_withdraw}}</td>
                        <td>{{$all_bet}}</td>
                        <td>{{$all_valid_bet}}</td>
                        <td>{{$win_loss}}</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

@endsection
@section('js')
<script src="/agent/js/laydate/laydate.js"></script>
<script>
    $('#collapseThree').addClass('show');
</script>
@endsection