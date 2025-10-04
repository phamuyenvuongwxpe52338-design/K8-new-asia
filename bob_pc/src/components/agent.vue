<template>
  <div class="_3qxkBsFe">
    <div class="_1SI39Ofv" v-if="show">
      <div class="_9-ZpLxb0">
        <img
          src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAFQAAAA+CAYAAAC1BDz9AAAAAXNSR0IArs4c6QAACf1JREFUeAHtXAtsHMUZntndO9tJHCAQHkWiNA+lcUhV2oBaC7VNIxLHd+ezfYmqlAqbqC1CiBZaGjUtMoRHUVpAlFKgKlQ4bVWl9tl3txcTU4oliBJVuNA2LVWREjUkTYE4be3YPt/5dqffODl777W7M3dnCPZKp52d+V/z7fwz/zxuCZm/yooAFZU2MDCgnR4ZvZ2YrE6U94NGzyhJEkoTxDQT/E4pHWaUHfOY2rGaGvXYpk2bxkRtFga0KxJ7hjB2q6ii85Ee4JwghL5KFPqKh2gDweDmfzjVQwjQrki8nhLzAGN4t3PwopQcVKjy1KoVy7rWrFmTKgSBa2C4qw8Nj7xOGFlbSNBcygNoRwjVbtrS7PtDbr2V3Ixiz0PDZ+6cB/MsOoyQ5YQYB8JR/R54axaGrlqorutXTRjsTfSdC4sBPofzd21tCd6XqX8WupnM3HsyzZ6YBzMXlbPPiAw6uiN6Y6bUEVAQBxhhwQzD/D0bgakBmpl7Dh48WMNLHAElhP0wW8T8Uy4C6FMvPnnqVIjn2wLKR3bQfCxXwPxzAQQY2c5zHQclBPJ3o/+8F7SLCoiZzzqHAPpS5qFLLnAElNOjn1APHTrkPR/RSyaT6sjICI9OatNMvZowczVcdAOa0o2o14Jy1kn1qHWuAC2n0g+KrHg8flEybd4NcHcAWN61lXypCtk4ZwHNoNel6xtJ2tTxXLIHqlRpsx2UMko/zPetgcCL6P/uL0cdTUKG5jygHMhqTXkKt4KLHUJAq+TorLt8NPrCqhSbDGGkmwqEnQxWFCVJFaK3BgJ/dqItpbwrEn0DaxWflJWBVp5e4NUWlaUzdmtENBpdkTJTfIXmArc8pmkSyujO8L59dSGf75hbPlE6tKwhDFClXNHGxsbkrLk8RlJlkpFOWOwazEzteHhDDQMrPBW8GF1ainRKlZ9y/lkDtDuqf4cxUi9jNFrPW6uWLz8gw+uWB0vmV7mlzaOj5HAo6B/g+bMCaE88fg1A2ZVniLsMU9GU9mIr5O5E2FP16Ppn0adfZE9VtDSlMfWWTGnFAR0cHPSYaWMP3LYqo1ToriiPYEA6JMQjSGwYrE2QZYac0u+3tPj/mMmoOKD/PHHyXrj6tRmFQndK3lzoUTuEeASJI5G+OrTO6RYmxE5JbEsw8KiVp6KA9ur69WiZ37UqdJvmYYii0HY+crrlEaWDbWqapJ8Dn/AsiRLaU7dyxVa+KGLVW7GwiS+4nnxvqBPKVKtCgfTuUFPTawL0QqQczHBE/yUWzz8jxAhigPmrUHOgHWAaubwVa6En3z31MIz+eK5CN88w9C+rVy6/3w2tDA3v17ujsU6AuU2En7dGhdLdALOtEJhcFhUR6Ja2q1f/AnS/DEBl5E9qRLu+pcX3J7f6ROj4hmPSYHthm1DLREVOU0VtQ3i0z06frDsWlRmNHqg1WeJFvP0LixLZFGCq+UBrs3+vDYlUEQBUPnHtp29LM9aDQVJokgAX/62yoNof8jU6vuSy96GT5unH0Ut/VKbWOJnxxpLFix6S4bXj6YnFvggXf1R0rg4gj1JFuQutMmYn31pWVkDD0bjPNI3tVgUC6RRcvW39+vVpAR5bUn50CCv09yHOvNGWML9wVFHID2o82mOiUUbZAO156aWLjdHxZ/Ntc5lD6a7mZt9hl9S2ZOFY7DpmkAcZMzbaEuYXpnAK72deyh4KBoPv5hc755QNUGN07Gm41OXOKvMp4FqvhYKB3fklYjl8WyORNh43DXazGOdUKPQb6lV3lrqiVRZAu2OxbcxgW0UrMUVP6QTm6kXDELcyw/H4skTa7MdLXeGWJ0OHECi8pbnpy5nnUu4lx6Hh/fuvgHs9KWsEKtPR6vf/XZaf8/HwDOsFESSEwTyn92+l6LfylgwoS6QwdWNLrELdpvl5y1CTP2su7JbXSofYEtvDJRyzZKRVMma2mjGVLglQrHF+DfHm5jyp7jISike7BS0Ue1ulXbW1tcchYVhWCupwDSIU2XpkqZUGtLf3hauZaT6WJU3gAfHdzlaf7y0BlqKkPNTCwLa3KIGbAsa+6YbMiUYKUO4eaTL5PIRLHc+Bq78CV3/CyTiRco/COiD3jAiPlRatdENPf/+l1jyZtBSg4Vj8LvSbn5dRiDhvjGoqd/WsZS8pWRYmHjcC0IctWaJJ1ZxItYoy5dILA4rtjNVoodLTQyjcEfL7j+YaUo5nr6L8GIsY/5aVxZh5gyxvhk8IUH68kW9nIDypzggQu9OXW4OBp8V43FMHAoFx7JI94J4jmxI+c112jviTEKCnh898Dys168TVYCaC/k3xqtvL7eq5tiyqqpIenBilV+bKE312DWhY1z8FV79HVME0PVW+Xeq0blqWTaKhoeE/cPsjNiTFi/CnDL74XJzAucQVoH19fVWYWu6BOCllaJ392Mz6ubM57y8FvCe5bt26yVKscAXoeCqNlRu2RlLRMPV6virJK8zW39+/EP3LMmHGKQb2nhzfDJcjoDgEcAPA/NYMi1hKIfTOUGPjCTEueeqRxCTvmmS2XqCUOq7IO1lmCyh/22aadUKILV0xJZi9xEMtTc8XKy93PgeSEuNBWbkY5X8ny5vh0zKJQveRRBILF0zOfSj9L632fr2Q3Erl9Ubj7YhCPiclH8uI1R61S4rXwlS05XVH4psQb95qoRVKqpTeEWpokA6yhZSBuCei32wQxg/OSl04Mvmsz+d7R4rZwlSwhZ5d+Tb5iQq5i5JeBPC/lmMW4+IRyFgq/SODmXeIcVqoKf1XlSp9mM0iiJCCgGIb4SdYX5QKcnngTr3aN7K0VOCB72GxscRtAPN2eJLU1ss5swz8e+MmzLKGymFm3mjY3RsLYeWlW1o4pSOIOS+sxIyIg2iOj28gJtmMAehLsLFG2s6zjJMYOLdtaWkKlyhnmj0LUBzZvizF6F/xxi+ZppBLdFx52dJH6uvrEyLs3H2TyZoaQxtdSk3lCkaNywHeSshYi5e8Fl7Dj/YU7fdFdCEc+B9E4SMCgT4RPifaLEBxcD8Ko5ucmNyUo4WmsT7n6uQcjOBdj1c+fnRj0QwNwHy1SlW+Ajd/eya3PKnpPjTcG2s3GSsLmNw0gMNlT8u3M7esC6M2ivDiTuCbIR0tQX8nXnjJWy+FVE210HNfbDgMFBYXIjrf89BPHsWxuCc/cuklz4h2Q6J117ib4dsZv/jQgcl3Bhjpx7z+OZxN2l+pFpkLuIYAHlsZbENuwXn5TOk7lDCdUjW6ZPHC32PzbmK266GpKlOMvHO4s22GuD4MLGfgXK/jI1WDKuE/Y7CpKXAELXG2uuSCRk/1oeHe6A78X60ZFMJnzQtKlcyEMfxvcxOE4fNphCTw2TTc8Qk1HHbF/TjuxxVG32YLPMdbNm489X6DJ1nNeTYRBP4P84FSe1oJL8oAAAAASUVORK5CYII="
          alt="icon"
        />
        <div class="_3_qzGcRD"><span class="_1N8mCmac">-</span><span>B</span><span>O</span><span>B</span><span>.</span><span>C</span><span>O</span><span>M</span><span class="_1N8mCmac">-</span></div>
      </div>
    </div>
    <div class="_2wDaFihi">
      <div class="_2Jk4HIIp"></div>
      <h1 class="_1K9Hh6Oi"></h1>
      <!-- <div class="_349CzCYy xJQe3jRu _1bjy_lS3"><span>加入我们</span></div> -->
      <div style="height: 80px"></div>
    </div>
    <div class="_1MsAz5sh">
      <h6>产品特色</h6>
      <div class="_3JT99ZzH">
        <div>
          <div class="_3lFRdQii _3ks1sana">
            <span class="Y5IwJYHm">会员统计</span>
            <div
              class="_3fLoMpEC"
              style="
                background: url('data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAYoAAADyBAMAAAChVp87AAAABGdBTUEAALGPC/xhBQAAAAFzUkdCAK7OHOkAAAAwUExURUxpcZeisP///z5OdD9Pcz5QdT1PdD5PdT5QdD5Obj5QdD5PdT5PdD5PdJijsT9QddVdH1EAAAAOdFJOUwD+ASRD2oCkvxDvYJBwn/jZpwAABA9JREFUeNrt3c9rHHUYx/GPzOzsTHbX0n+gh4L3L+yu1tWQgaSFnDJQg7YGNtA0WorsQiNpesmAFAM9bA4pQnswoFsEK1mohYqH7rmXXMSDHmL9AySQzm5+dBl3okEyHsqzGNhHPm/Ilxw2DC8YZrOE5wle2et//IZhjwoqqKCCCiqooIIKKqigggoqqKCCCiqooIIKKqigggoqqKCCCiqooIIKKqigggoqTr7SxMSEAYqH3yfHmkZF3K8F3ES/q8nxVKHC6xSLxVVgEf0+To7HChXWi+R8y3zkzX1hnng/5f3z3q/qFPah4vzuSuPrcvRp47ty9OzZQ3WK3M79OQOMxnP9Y2MBeGdjYVWdwulFG98CznQbKEyHgN29hOOKoe858pFvVX1sFR8AUz/MAJVr7+tT5G4AldDrYMt4M5jy8TkqvjpFkrsOAxt4OzmKsKBJkYSk7Lb230AydcANtCvcr4CpunaF1Xz0ZnNVuwLn4ngJ6hUoTfJTEhVUUEEFFVRQQQUVVFBBBRVUUEEFFVRQQQUVVFBBBRVUUEEFFVRQQQUVVFBBBRVUUEEFFVRQQcV/04XrJjVBqVBxLqoepCYoFSou+1bD93qpCUplCrsHfNlOT1BqU+R3gEyYnqDUpnBCYKx+NEG5//cE5THF72eHPSTVWk7naIIyOUKN83qFLvKROTZBqU/hbS4htwRU6n9NUD7ElK9PUe7hMDeADxswsHFM8fz0kHcGyDUNUhOUCt/1tpZSE5QaFVZ0NEH5tK1Xke/Oz8+3UhOU6hRu3C9MTVAqUqQnKPkpiQoqqKCCCiqooIIKKqigggoqqKCCCiqooIIKKqigggoqqKCCCiqooIIKKqigggoqRF2Yg35FOdq4qF9xy7e/Ua+wD4Car12R3UtGfLQrMkHypV0xUgey69oVpxLFNhVD88+s1rXNiKVzAyATaptLSufsAWNt7QrrJbBstCuweeXdDv7ptdND3xn8Oyfen4X+1ibBGGOMMcYYG+pFU7K8SeEVPjGQ5P183QyyaErW3ReQlN2vdiDpl2ajM8iiKYhalilqLasquYLVXbWW/QEWTUGS80CksDrCK+R3gHvtARZNQdLYjyJFYQewjeQODIBMfYBFUxBkzeRECje0v4eUPdaCtJroR7KBTJG5UY3fgyBv+tHoB5BW6ELSVSNTnLp9za4aCCrH8UUISxZNCbIOIFT0gEoouUJzvHTZQFa5J3v5rFAxsg2465Jb8BJwN4CoXFPGri0u3txdEP4tLrsteQbOJo9O8aIpUU9WVm5HdyTP8j3ADYQKR6awIkgT3lH2S+GzfCQA3ggGWDR1kgpsXhkV3bWF3fFSozXAoqkTVThx/BkkPY7jDzF0rY1DVmkcjLH/c38CToekZm5/HesAAAAASUVORK5CYII=')
                  no-repeat;
              "
            ></div>
            <div class="osbRfsRg"></div>
          </div>
          <div class="_3JEzbcJZ">会员统计实时更新，一目了然</div>
        </div>
        <div>
          <div class="_3lFRdQii _2YbIdTYD">
            <span class="Y5IwJYHm">报表明细</span>
            <div
              class="_3fLoMpEC"
              style="
                background: url('data:image/png;base64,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')
                  no-repeat;
              "
            ></div>
            <div class="osbRfsRg"></div>
          </div>
          <div class="_3JEzbcJZ">数据分析报表，清晰明白</div>
        </div>
        <div>
          <div class="_3lFRdQii BsLH4N-Y">
            <span class="Y5IwJYHm">账单详情</span>
            <div
              class="_3fLoMpEC"
              style="
                background: url('data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAKgAAABYCAMAAABWB0yfAAAABGdBTUEAALGPC/xhBQAAAAFzUkdCAK7OHOkAAAA8UExURUxpcT5QdT5PdD9Pbz5PdJeisD9Pcz5QdD1Pcz5QdT9PdD5QdT5PdT5Pcz5QdD1PdD5QdT5QdZijsT9QdTWe24MAAAASdFJOUwC/IBBg/kDfgKAwz3BQ75DvjxpVlsQAAAFxSURBVHja7djLisMwDAVQWfZYsvNqq///18EVyaSPRaGdJIV7NhF4kYsFCVwCgN1kOhS9E5cDS7SfystU/Wl3mBzbRDsSnadQbg8K3WCRdrexK7SLbglaCrmc/oIOSi52wtQkU9rakJhCojzF2jMVJVZuiU9xCSphldNNlmljOlrpSjDJSSx0oU1tyaZz0GSJmirXnMx5SGoSaWu52Knn6zTZSWub/Eo9qIhfvZmImJPOzrS5UMbep7OIksuWPGhv7Isvk2pKQ64c2yZ2WL7w4G/VkVs+V+fVPw8URWlbuYWcpEVrIXuLRL26sVPX+5dgJe/zU4x1nqhNQZyN4kI7KbZSyF0+gN4mhVZKoEX4oqCfg6CHDypp0R06qK1g9QAAAADoR9GPoh9FP4p+FP0o+lH0ow/96L84aD/6CLUjgqIfxeoBAAAA0I+iH0U/in4U/Sj60S/qRy9b+PlAP/rKa952eb0fRVOCoAiKfhSrf+YXdb9Jia2K/cgAAAAASUVORK5CYII=')
                  no-repeat;
              "
            ></div>
            <div>
              <div class="_1cOWT0xI"></div>
              <div class="_27lMo04X"></div>
              <div class="_3j_9ziO7">
                <div></div>
              </div>
            </div>
          </div>
          <div class="_3JEzbcJZ">各类营收明细专业为你呈现</div>
        </div>
        <div>
          <div class="_3lFRdQii _1ca3eLP3">
            <span class="Y5IwJYHm">佣金报表</span>
            <div
              class="_3fLoMpEC"
              style="
                background: url('data:image/png;base64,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')
                  no-repeat;
              "
            ></div>
            <div class="osbRfsRg"></div>
          </div>
          <div class="_3JEzbcJZ">数据分析报表，清晰明白</div>
        </div>
      </div>
      <h6>联系我们</h6>
      <div style="line-height:1.5;padding-bottom:60px" v-html="dataBox4.content"></div>
      <div class="nWrs4LUF" v-if="false">
        <div class="DNbIv4F4" @click="openKefu">
          <img src="/static/image/icon_logo-edb7.png" alt="" />
          <div class="_2cnwpQ2v">合营咨询：</div>
          <div class="_3BWOqozu">(点击直接联系，联系时请提供用户名)</div>
        </div>
        <div class="_28ZbiGhr" @click="open('https://www.flygram3.com/')">
          <img
            src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAIwAAACMCAMAAACZHrEMAAAABGdBTUEAALGPC/xhBQAAAAFzUkdCAK7OHOkAAAMAUExURUxpcf9/f8x/Zv/////+/tuEa8x7ZfGThP///////////8h8YMx8Xsl4Wst2Xs15Xcp3Wct3W8x2W8p5XMt4W8p3Wst3Wsx4Wsl1Xct3Wcx3Wct8Yct3Wsp2Wsp2Wst3Wsx5Xd6ag/ju6s17YMx4W816XMp3Wct3Wvjc1PDDt8x5XMt3Wst3WvHLwMt4W/K4p+Gun9KJcMx5XOi7q/W4pOa+sPTKvd+jjv///v38/OzJvfTTx/79/Omrlsp8X/79/OiyoPz49ticiPnu6vDZ0PTUzf78/PDBsv37+vbj3P37+vvn4PDYz/HPxPrd09SFa+nHvPfVyct2WdGFa9eKcP359/zv6/Oznvrn4fjc0u3Ow+S7rffs5+W2p//+/st2Wd+rmc6AZPbo4/LKvPzy8Prz8d+smvHPw+nDtee8rtWOdPTQxNeNdO7Rx+i/sOW7q/nl3eOzofTSx+eoku7Hu+CZgfvw7Pz18+u+ru2zoP319N6bhf////f29vvTxvrLu/zf1vrJufzb0PnBr//7+f7v6vzd0vm8qP729P3m3/zi2f/39PvYzP3s5vze1fvVyf3k2/rNvvrEsv/49v7w7Pi5pPz7+//9/f/8+/708PvQwfvUyPrDsf7+/frFtP////Ly8v/+/fvaz/rHtv////m7pvzZzf3j2vX19fPz8/38/P3l3v749f718vvWyv3o4vnArvzg1/m9qf/5+PvPwPvRw/3k3fvSxf7t6Pm+q/rMvfnCsP3n4P3q5Pm/rP3p4/7x7Pvc0v7y7/rGtff39/j4+Pi4ov7x7vr6+vrIuPTAsPbn4/Pi3vLZ1NWViuOklfPVzfzaz9majvz29fXFtvjTyN6fkuzTz/jr6PHQyNmkm9WZj+W3ru+8r/ju6+OqnffXzumxovbe2Pv08u/c2f75+Pjj3fS8qtifluGvpenFvfjPwt6rof7u6OC4svO0oe21p+msnOzKw/jIuee8suWzqe2vnfvx7/vp5PDt7fzt6dGQheK/ueXMx/Dm5Pfy8bnW+gYAAAD4dFJOUwACCsEMBw0DAT2RERktFB9HMSVCoGGAOxeJSympclxWxdRHHGU2kJf+/my6Uf53/CTSsuv/GP3f+97y7/ThIvHppTOKVRDq8texyf09k/OXL/fYvrOx8/Xj22ITW4f4z+e6cdHFdkaybXZW2sJ6XlH1m8LHqLTc9LvX4p/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////+RE/wcAAAFu1JREFUeNrtnHdYFFfbxj9IIBpFBKQoIi5FWCJFEVAQRVFRsX6xJupnYoum9/JedolKFKMxligSzJVoEEViFxuYoiwLvPTelx46gsTy3efM7s4MM7trMLne94/cnmvOM6c88+M5Z/qs//OP/tE/+kf/rerVq5ee3nPdpaenh4r/BIeBgYG+vr6hSvoQigjT0xM986c0ffrUqWOmTBk/dtno0eER4aNHLxs7dvyUKWOmTp0+/c95EoWZ8PyTasL8+c8QljFgITBREVGAoTRjCM0z8+f/CWeiMKvseuuWnZ3dkiWBE1aOGR+hUePHrJwQuGQJmj6Jw1WiMHZez+rQ5MleM5ZMmD5l7LJl4RFaFI4oTZk+YckMr8mTdfn0shOF6f2stjmr95zB5Dl2q56fP3XK6Ign0OgpU+c/v8puzmQDMp01e362t24YIYr+y3OWBIqNjrbxClwy52VDivNXwQDlOYOX7QLHTBEbHe3jNWVMoN3LBmRn7ymMEMVjxqoJ08cKx0f3aI2dPmHVDA+K89QwdIQMvexWYYB6qLFjVtl5sWPVYxgaFn2vGfOnLot4Ci2bOn+Glz4JztPA0LDMePX5noaFncnPvzqDBqenMBgizJY+Hq/OHxvx1Bo7/1UPMpExVD2CAYuBvteSCeMxb59eo8dPWOKlbwCaHsBgiGhYJkyNivhLFDV1AoLDDpUuGMF08ZgxfUqkiCIiI5C0lwk1ZfoMD3bi6Ibhx2VO4FTFgfCD4UgHqbh25MFIJG4Z2yYynKnj9zm0bGrgnD4sjU4YlkXfa07gyvHbDh08dBDpkEahEtLYhtd//MrAOdjHQaMbhsfSZ86kz8Zv4+vQtkNI3QpF2kDIROrGfjZpTh9CoxuGzxL42VeKbQokxpE2G0LG2sy6SJ9zX30WyNDohmFZ+nkErvyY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"
            alt=""
          />
          <div class="_1HqH_rpz">
            <div>Flygram：</div>
            <div></div>
          </div>
          <div class="_3zjPfaMx">(点击图标前往下载工具)</div>
        </div>
        <div class="_28ZbiGhr" @click="open('https://skype.gmw.cn/')">
          <img src="/static/image/icon_skype-205f.png" alt="" />
          <div class="_1HqH_rpz">
            <div>Skype：</div>
            <div>live:.cid.abd79c917c885961</div>
          </div>
          <div class="_3zjPfaMx">(点击图标前往下载工具)</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'agent',
  data() {
    // 1常见问题  2隐私政策  3免责说明  4联系我们  5代理加盟  7关于我们 8博彩责任
    return { jumpUrl: null, dataBox1: {}, dataBox2: {}, dataBox3: {}, dataBox4: {}, dataBox5: {}, dataBox7: {}, dataBox8: {}, show: false };
  },
  components: {},
  created() {
    let that = this;

    let arr = [4];
    arr.forEach(el => {
      that.getAllCont(el);
    });
  },
  mounted() {},
  methods: {
    getAllCont(type) {
      let that = this;
      that.show = true;

      that.$apiFun
        .post('/api/article', { type })
        .then(res => {
          let name = 'dataBox' + type;
          that[name] = res.data;
          that.show = false;
        })
        .catch(res => {
          that.show = false;
        });
    },
    open(url) {
      this.jumpUrl = url;
    },
    openKefu() {
      let that = this;
      that.showTost('正在链接人工客服');
      that.$apiFun.post('/api/getservicerurl', {}).then(res => {
        console.log(res);
        if (res.code != 200) {
          that.showTost(res.message);
        }
        if (res.code == 200) {
          that.jumpUrl = res.data.url;
        }
      });
    },
    showTost(title) {
      $('body').append(`
            <div class='ant-message' style='top: 400px;'><span><div class='ant-message-notice'><div class='ant-message-notice-content'>
            <div class='ant-message-custom-content ant-message-info'><span role='img' aria-label='info-circle' class='anticon anticon-info-circle'>
            <svg viewBox='64 64 896 896' focusable='false' data-icon='info-circle' width='1em' height='1em' fill='currentColor' aria-hidden='true'>
            <path d='M512 64C264.6 64 64 264.6 64 512s200.6 448 448 448 448-200.6 448-448S759.4 64 512 64zm32 664c0 4.4-3.6 8-8 8h-48c-4.4 0-8-3.6-8-8V456c0-4.4 3.6-8 8-8h48c4.4 0 8 3.6 8 8v272zm-32-344a48.01 48.01 0 010-96 48.01 48.01 0 010 96z'></path></svg></span><span>
            ${title}
            </span></div></div></div></span>
            </div>`);
      setTimeout('$(".ant-message").detach()', 2000);
    },
  },
  watch: {
    // 新窗口打开页面，解决浏览器拦截问题
    jumpUrl() {
      if (this.jumpUrl) {
        window.open(this.jumpUrl, '_blank');
      }
      this.jumpUrl = null;
    },
  },
};
</script>

<style lang="scss" scoped>
.fangda {
  animation: _308UEapr 0.5s ease-out;
}
.hover {
  display: none;
}
._3gi7jqcw:hover ._2JoosS9F {
  display: none;
}
._3gi7jqcw:hover .hover {
  display: block;
}
._3gi7jqcw._12ZkQT2g ._2JoosS9F {
  display: none;
}
._3gi7jqcw._12ZkQT2g .hover {
  display: block;
}
._1rdiSS19 ._1TurqGH- {
  width: 140px !important;
}
._1rdiSS19 .swiper-wrapper {
  display: flex;
  justify-content: center;
}
</style>
