{if ($pwd_show_policy === "always") || ($pwd_show_policy === "onerror" && $resetpasswordresult && $resetpasswordresult !== "passwordchanged") }
<div class="ppolicy alert shadow alert-warning">
    <span>{$msg_policy|unescape: "html" nofilter}</span>
    <ul class="fa-ul text-left">

        <!-- pwd_min_length criteria -->
        {if $pwd_min_length }
            <li id="ppolicy-pwd_min_length-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policyminlength|unescape: "html" nofilter} {$pwd_min_length}</span>
            </li>
        {/if}

        <!-- pwd_max_length criteria -->
        {if $pwd_max_length }
            <li id="ppolicy-pwd_max_length-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policymaxlength|unescape: "html" nofilter} {$pwd_max_length}</span>
            </li>
        {/if}

        <!-- pwd_min_lower criteria -->
        {if $pwd_min_lower }
            <li id="ppolicy-pwd_min_lower-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policyminlower|unescape: "html" nofilter} {$pwd_min_lower}</span>
            </li>
        {/if}

        <!-- pwd_min_upper criteria -->
        {if $pwd_min_upper }
            <li id="ppolicy-pwd_min_upper-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policyminupper|unescape: "html" nofilter} {$pwd_min_upper}</span>
            </li>
        {/if}

        <!-- pwd_min_digit criteria -->
        {if $pwd_min_digit }
            <li id="ppolicy-pwd_min_digit-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policymindigit|unescape: "html" nofilter} {$pwd_min_digit}</span>
            </li>
        {/if}

        <!-- pwd_min_special criteria -->
        {if $pwd_min_special }
            <li id="ppolicy-pwd_min_special-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policyminspecial|unescape: "html" nofilter} {$pwd_min_special}</span>
            </li>
        {/if}

        <!-- pwd_complexity criteria -->
        {if $pwd_complexity }
            <li id="ppolicy-pwd_complexity-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policycomplex|unescape: "html" nofilter} {$pwd_complexity}</span>
            </li>
        {/if}

        <!-- pwd_forbidden_chars criteria -->
        {if $pwd_forbidden_chars }
            <li id="ppolicy-pwd_forbidden_chars-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policyforbiddenchars|unescape: "html" nofilter} {$pwd_forbidden_chars}</span>
            </li>
        {/if}

        <!-- pwd_diff_last_min_chars criteria -->
        {if $pwd_diff_last_min_chars }
            <li id="ppolicy-pwd_diff_last_min_chars-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policydiffminchars|unescape: "html" nofilter} {$pwd_diff_last_min_chars}</span>
            </li>
        {/if}

        <!-- pwd_no_reuse criteria -->
        {if $pwd_no_reuse }
            <li id="ppolicy-pwd_no_reuse-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policynoreuse|unescape: "html" nofilter}</span>
            </li>
        {/if}

        <!-- pwd_diff_login criteria -->
        {if $pwd_diff_login }
            <li id="ppolicy-pwd_diff_login-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policydifflogin|unescape: "html" nofilter}</span>
            </li>
        {/if}

        <!-- use_pwnedpasswords criteria -->
        {if $use_pwnedpasswords }
            <li id="ppolicy-use_pwnedpasswords-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policypwned|unescape: "html" nofilter}</span>
            </li>
        {/if}

        <!-- pwd_no_special_at_ends criteria -->
        {if $pwd_no_special_at_ends }
            <li id="ppolicy-pwd_no_special_at_ends-feedback">
                <span aria-hidden="true" class="icon fa fa-li"> </span>
                <span class="sr-only"></span>
                <span class="ppolicy-criterion-text">{$msg_policyspecialatends|unescape: "html" nofilter}</span>
            </li>
        {/if}

        <!-- entropy criteria -->
        {if $pwd_display_entropy }
            <li>
                <span id="ppolicy-checkentropy-feedback" aria-hidden="true" class="icon fa fa-li"> </span>
                {if $pwd_check_entropy }
                    <span trspan="checkentropyLabel" data-CHECKENTROPY_REQUIRED="1" data-CHECKENTROPY_REQUIRED_LEVEL="{$pwd_min_entropy}">{$msg_policyentropy|unescape: "html" nofilter}</span>
                {else}
                    <span trspan="checkentropyLabel" data-CHECKENTROPY_REQUIRED="0">{$msg_policyentropy|unescape: "html" nofilter}</span>
                {/if}
                <div id="entropybar" class="progress">
                    <div class="progress-bar" role="progressbar" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
                </div>
                <div id="entropybar-msg" class="alert alert-secondary entropyHidden"></div>
            </li>
        {/if}

    </ul>
</div>
{/if}
<div id="json-policy" data-policy='{$json_policy}'></div>
<div id="resetpasswordresult" data-result='{$resetpasswordresult}'></div>
<div id="ppolicy_status">
    <span id="ppolicy_completed">{$msg_ppolicy_completed}</span>
    <span id="ppolicy_notcompleted">{$msg_ppolicy_notcompleted}</span>
    <span id="ppolicy_unknown">{$msg_ppolicy_unknown}</span>
    <span id="ppolicy_waiting">{$msg_ppolicy_waiting}</span>
    <span id="ppolicy_information">{$msg_ppolicy_information}</span>
</div>
