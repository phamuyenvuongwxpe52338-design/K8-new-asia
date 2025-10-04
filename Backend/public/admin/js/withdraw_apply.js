$(document).ready(function() {
    function get_count() {
        $.ajax({
            url: '/cms/alert',
            type: 'post',
            success: function(res) {
                $('#withdraw_apply_audio').attr('src','');
                $('#withdraw_apply_audio')[0].pause();
                $('#activity_apply_audio').attr('src','');
                $('#activity_apply_audio')[0].pause();
                $('#agent_apply_audio').attr('src','');
                $('#agent_apply_audio')[0].pause();
                $('#recharge_apply_audio').attr('src','');
                $('#recharge_apply_audio')[0].pause();
                if (res.alert_type == '1' || res.alert_type == '3') {
                    // $('.alert-item').addClass('show');
                    // $('#recharge').text(res.recharge_apply);
                    // $('#withdraw').text(res.withdraw_apply);
                    // $('#agent_apply').text(res.agent_apply);
                    // $('#activity_apply').text(res.activity_apply);
                }
                if (res.alert_type == '1' || res.alert_type == '3') {
                    if (res.withdraw_apply > 0 && res.withdraw_apply_audio) {
                        $('#withdraw_apply_audio').attr('src',res.withdraw_apply_audio);
                        $('#withdraw_apply_audio')[0].play();
                    }
                    
                }

            }
        })
    }
	
    setInterval(function(){ get_count();}, 5000)
})