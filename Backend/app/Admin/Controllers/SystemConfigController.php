<?php
namespace App\Admin\Controllers;

use App\Admin\Forms\ClearForm;
use Dcat\Admin\Http\Controllers\AdminController;
use App\Admin\Forms\PaySetting;
use App\Admin\Forms\SiteSetting;
use App\Http\Controllers\Controller;
use Dcat\Admin\Widgets\Card;
use Dcat\Admin\Layout\Content;

class SystemConfigController extends AdminController
{
    public function index(Content $content)
    {
        return $content
            ->title('Cài đặt thanh toán')
            ->body(new Card(new PaySetting()));
    }

    public function siteSetting(Content $content)
    {
        return $content
            ->title('Cài đặt trang web')
            ->body(new Card(new SiteSetting()));
    }

    public function clear(Content $content)
    {
        return $content->title('Xóa dữ liệu')->body(new Card(new ClearForm()));
    }
}