<?php

namespace App\Admin\Forms;

use App\Models\ActivityApply;
use App\Models\GameRecord;
use App\Models\Message;
use App\Models\Recharge;
use App\Models\Suggestion;
use App\Models\SystemConfig;
use App\Models\TransferLog;
use App\Models\UserCard;
use App\Models\UserOperateLog;
use App\Models\Usersmoney;
use App\Models\Withdraw;
use App\User;
use Dcat\Admin\Widgets\Form;

class ClearForm extends Form
{
    /**
     * Handle the form request.
     *
     * @param array $input
     *
     * @return mixed
     */
    public function handle(array $input)
    {
        $save_days = $input['save_days'] ?? '';
        $time = date('Y-m-d',strtotime("-".$save_days." days"));
        if ($save_days != '') {

        }
        foreach ($input['clear'] as $k => $v) {
            if ($v == "users_table") {
                $uids = User::whereDate('created_at','<',$time)->where('isagent',0)->pluck('id');
                Withdraw::whereIn('user_id',$uids)->delete();
                GameRecord::whereIn('user_id',$uids)->delete();
                Recharge::whereIn('user_id',$uids)->delete();
                UserOperateLog::whereIn('user_id',$uids)->delete();
                TransferLog::whereIn('user_id',$uids)->delete();
                UserCard::whereIn('user_id',$uids)->delete();
                Suggestion::whereIn('user_id',$uids)->delete();
                Message::whereIn('user_id',$uids)->delete();
                Usersmoney::whereIn('user_id',$uids)->delete();
                ActivityApply::whereIn('user_id',$uids)->delete();
                User::whereDate('created_at','<',$time)->where('isagent',0)->delete();
            }
            if ($v == "game_record_table") {
                GameRecord::whereDate('created_at','<',$time)->delete();
            }
            if ($v == "finance_table") {
                Recharge::whereDate('created_at', '<', $time)->delete();
                Withdraw::whereDate('created_at', '<', $time)->delete();
                TransferLog::whereDate('created_at', '<', $time)->delete();
            }
            if ($v == "agent_table") {
                User::whereDate('created_at','<',$time)->where('isagent',1)->delete();
            }
            if ($v == "activity_table") {
                ActivityApply::whereDate('created_at', '<', $time)->delete();
            }
            if ($v == "log_table") {
                UserOperateLog::whereDate('created_at', '<', $time)->delete();
            }
        }
        return $this
            ->response()
            ->success('Xóa dữ liệu thành công')
            ->refresh();
    }

    /**
     * Build a form here.
     */
    public function form()
    {
        $this->confirm('Bạn có chắc chắn muốn xóa không?', '');
        $this->tab('Dữ liệu hệ thống', function () {
            $options = ['users_table' => 'Dữ liệu thành viên', 'game_record_table' => 'Dữ liệu cá cược', 'finance_table' => 'Dữ liệu tài chính'
                        ,'agent_table' => 'Dữ liệu đại lý','activity_table' => 'Dữ liệu hoạt động','log_table' => 'Dữ liệu nhật ký'];
            $this->checkbox('clear', 'Xóa dữ liệu')->options($options);
            // $this->text('users_table','Số ngày lưu giữ dữ liệu thành viên');
            // $this->text('game_record_table','Số ngày lưu giữ dữ liệu cá cược');
            // $this->text('finance_table','Ngày lưu giữ dữ liệu tài chính');
            // $this->text('syslogday', 'Số ngày lưu giữ dữ liệu đại lý');
            // $this->text('syslogday', 'Số ngày lưu giữ dữ liệu hoạt động');
            // $this->text('syslogday', 'Ghi lại số ngày lưu giữ dữ liệu');
            $this->number('save_days', 'Số ngày lưu trữ');
        });
    }

    /**
     * The data of the form.
     *
     * @return array
     */
    public function default()
    {
        return [
            'name'  => 'John Doe',
            'email' => 'John.Doe@gmail.com',
        ];
    }

}
